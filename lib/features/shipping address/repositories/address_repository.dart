import 'package:myappshirts/features/shipping%20address/models/address.dart';

class AddressRepository {
  List<Address> getAddresses() {
    return [
      Address(
        id: '1',
        label: 'Home',
        fullAddress: '123 Main St, Springfield, IL 62701',
        city: 'Springfield',
        state: 'IL',
        zipCode: '62701',
        isDefault: true,
        type: AddressType.home,
      ),
      Address(
        id: '2',
        label: 'Office',
        fullAddress: '456 Corporate Blvd, Metropolis, IL 62960',
        city: 'Metropolis',
        state: 'IL',
        zipCode: '62960',
        type: AddressType.office,
      ),
      Address(
        id: '3',
        label: 'Other',
        fullAddress: '789 Elm St, Smalltown, IL 62002',
        city: 'Smalltown',
        state: 'IL',
        zipCode: '62002',
        type: AddressType.other,
      ),
    ];
  }

  Address? getDefultAddress() {
    return getAddresses().firstWhere(
      (address) => address.isDefault == true,
      orElse: () => getAddresses().first,
    );
  }
}
