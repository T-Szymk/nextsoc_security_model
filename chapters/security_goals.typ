#import "../template.typ": *

// security goals

= Security Goals
#linebreak()

The following core security goals provide a high-level summary of the features which #chip_name should be met to secure and establish trust:


+ #text(weight: "bold")[Device is uniquely identifiable] #fake_label("goal_1")
  - To interact with a device instance, that instance must be uniquely identifiable. The identity must be attestable and that attestation must be verifiable to prove the devices identity (see Goal @goal_3).
 
+ #text(weight: "bold")[Device supports a security lifecycle] #fake_label("goal_2")
  - The security state of a device within its security lifecycle depends on software versions, run- measurements, hardware configuration, status of debug ports, and on the product lifecycle phase. Product lifecycle phases include, for example, development, deployment, returns, and end-of-life. Each security state defines the security properties of the device. The security state must be attestable, see Goal @goal_3, and may impact access to bound data, see Goal @goal_9.

+ #text(weight: "bold")[Device is securely attestable] #fake_label("goal_3")
  - The trustworthiness of a device must be established. This requires that its identity, see Goal @goal_1, and security state, see Goal @goal_2, are proven through attestation. To have validity, device identification and attestation data must be part of a device governance regime.

+ #text(weight: "bold")[Device ensures that only authorised software can be executed] #fake_label("goal_4")
  - Secure boot and secure loading processes are necessary to ensure that only authorized software can be executed on the device. See also Goal @goal_6. Allowing unauthorized software is acceptable only if such software cannot compromise the security of the device.

+ #text(weight: "bold")[Device supports secure update] #fake_label("goal_5")
  - Device software, credentials, programmable hardware configuration, must be updateable to resolve security issues or to provide feature updates. Updates must not compromise the device security. Authentication of an update is required. However, execution of any updated software must be authorized in accordance with Goal @goal_4. 

+ #text(weight: "bold")[Device prevents unauthorised rollback of updates] #fake_label("goal_6")
  - Updates are necessary to resolve known security issues, or provide feature updates, see Goal @goal_5. Preventing rollback, known as anti-rollback, to a previous version with a known (and subsequently fixed) vulnerability is essential. However, authorized rollback for recovery purposes may be allowed.

+ #text(weight: "bold")[Device supports isolation] #fake_label("goal_7")
  - Isolation of a trustworthy service from less trusted or untrusted services is essential to protect the integrity of that service. More generally, isolation boundaries aim to prevent one service from compromising other services, for example, between any on-device services and between on-device services and the connected world.

+ #text(weight: "bold")[Device supports interaction over isolation boundaries] #fake_label("goal_8")
  - Interaction over isolation boundaries, see Goal @goal_7, is essential if isolated services are to serve a purpose. Any such interaction must not be able to compromise the interacting services or device. This will require validation of exchanged data. It may also be necessary to ensure the confidentiality and integrity of any data exchanged.

+ #text(weight: "bold")[Device supports unique binding of sensitive data to the device] #fake_label("goal_9")
  - Sensitive data, for example, user or service credentials, or secret keys, must be bound to a device to prevent disclosure outside of the device. It may also be required to bind such data to prevent disclosure beyond its owner. Inherently secure storage or confidentiality and integrity assured storage may be used. Where binding relies on cryptography and keys, see Goal 10, the keys are sensitive data and so must be bound to the device or the data owner. It may also be necessary to bind the data to the security state, for example, to deny access during debug, see Goal @goal_2.

+ #text(weight: "bold")[Device supports a minimal set of trusted services and cryptographic operations that are necessary for the device to support the previous goals.] #fake_label("goal_10")
  - Trusted services may include configuration of the hardware to support security lifecycle (see Goal @goal_2), isolation (see Goal @goal_7), and cryptographic services that may use bound secrets (for example, keys) used to support attestation (see Goal @goal_3), secure boot and secure loading (see Goal @goal_4), and binding of data (see Goal @goal_9). The trusted services must be kept as small as possible to enable analysis and reduce the likelihood flaws.

#pagebreak()

