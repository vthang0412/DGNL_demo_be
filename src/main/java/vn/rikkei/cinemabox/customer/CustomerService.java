package vn.rikkei.cinemabox.customer;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import vn.rikkei.cinemabox.customer.dto.CustomerRequest;
import vn.rikkei.cinemabox.customer.dto.CustomerResponse;
import vn.rikkei.cinemabox.common.PageResponse;
import vn.rikkei.cinemabox.common.ResourceNotFoundException;

@Service
@Transactional(readOnly = true)
public class CustomerService {

    private final CustomerRepository customerRepository;

    public CustomerService(CustomerRepository customerRepository) {
        this.customerRepository = customerRepository;
    }

    @Transactional
    public CustomerResponse create(CustomerRequest request) {

        if (customerRepository.existsByEmail(request.email())) {
            throw new ConflictException("Email đã tồn tại");
        }

        Customer customer = new Customer();

        customer.setFullName(request.fullName().trim());
        customer.setEmail(request.email().trim());
        customer.setPhone(request.phone());
        customer.setMemberLevel(
                request.memberLevel() == null
                        ? "STANDARD"
                        : request.memberLevel()
        );

        Customer saved = customerRepository.save(customer);

        return CustomerResponse.from(saved);
    }

    public CustomerResponse getById(Long id) {

        Customer customer = customerRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Customer not found")
                );

        return CustomerResponse.from(customer);
    }

    public PageResponse<CustomerResponse> getAll(int page, int size) {

        if (page < 0) {
            throw new BadRequestException("page phải lớn hơn hoặc bằng 0");
        }

        if (size < 1 || size > 50) {
            throw new BadRequestException("size phải từ 1 đến 50");
        }

        Pageable pageable = PageRequest.of(
                page,
                size,
                Sort.by(Sort.Direction.ASC, "id")
        );

        Page<Customer> customerPage =
                customerRepository.findAll(pageable);

        return new PageResponse<>(
                customerPage.getContent()
                        .stream()
                        .map(CustomerResponse::from)
                        .toList(),
                customerPage.getNumber(),
                customerPage.getSize(),
                customerPage.getTotalElements(),
                customerPage.getTotalPages()
        );
    }
}