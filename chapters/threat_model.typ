#import "../template.typ": *

// allow table figures to break across pages
#show figure: set block(breakable: true)

// threat model
#set page(flipped: true)
= Threat Model
#linebreak()

== Attack Profiles
#linebreak()
An attacker profile is based on factors like the tools that are accessible to the attacker, the level of access to the target of evaluation, and expertise of the attacker to use these methods. These factors are described in the following tables.

#figure(
  table(
    columns: (auto, auto, auto),
    align: (x,y) => {
      if y == 0 or x == 1 {horizon} else {left}
    },
    table.header(
      [*Attack Tools*], [*Type of Attack*], [*Purpose and Usage*],
    ),

    [Debuggers, fuzzing devices, image reverse engineering tools, and software payloads],
    [Logical fault injection], 
    [Find logical and functional vulnerabilities and exploit those to achieve unauthorized operations.],

    [Clock fault injectors, voltage fault injectors, electromagnetic fault injectors, optical fault injectors, and micro probing], 
    [Environmental fault injection], 
    [Alter the execution flow of the critical decision points, especially in the early execution.],

    [Power analysers, timing analysers (scopes, etc.), low speed bus analysers, and optical emission analysers], [Side channel analysis], [Infer security sensitive information by analysers various operational conditions.],
    [Microscopic imaging, reverse engineering, scanning electron microscope imaging, and @FIB], 
    [Chip invasive attacks], 
    [Decapsulation, de-packaging, and re-bonding to probe the internals of the chip.],
  ),
  caption: "Tools Available to Attacker"
) <table:attack_tools>

#linebreak()

#figure(
  table(
    columns: (0.2fr, 0.4fr, 0.4fr),
    align: (x,y) => {
      if y == 0 {horizon} else {left}
    },
    table.header(
      [*Type of Access*], [*Levels of Access*], [*Attack Paths Available*],
    ),
    [Physical access], 
    [Unrestricted access for physical and logical attacks.], [Chip invasive attacks and chip non-invasive attacks],

    [Remote access], 
    [Limited access for attacks with both privileged and unprivileged access rights.], 
    [Chip non-invasive attacks and network attacks],
   
  ),
  caption: "Type of Access to Level of Access"
) <table:attack_access>

#pagebreak()

#figure(
  table(
    columns: (0.1fr, 0.5fr, 0.4fr),
    align: (x,y) => {
      if y == 0 or x == 0 {horizon} else {left}
    },
    table.header(
      repeat: true,
      [*Proficiency level*], [*Definition*], [*Detailed definition*],
    ),
    [Expert], 
    [Can use chip invasive, fault injections, side channels, and logical tools. Understands hardware and software in depth.

    Familiar with implementation:

    - Algorithms
    - Protocols
    - Hardware structures
    - Principle and security concepts
    ], 
    [ 
    - Having a capability to implement newly published attacks (typically based on a paper or a related patent), or a capability to devise new attack techniques or attack paths not addressable by off-the-shelf benches and tools and well prescribed and available sets of procedures. This also includes redesigning or implementing of attack techniques, attack paths, setups or procedures for well- established complex attacks, where the novelty or the need for adaptation is, for example, related to a specific target or implemented countermeasures. \
    and
    - Having a deep knowledge or extensive training or experience in implemented algorithms, protocols, hardware structures, security behaviour, principles and concepts of security employed that allows for understanding the concepts of state-of-the art attacks and attack procedures.
    OR \
    - Having a capability to operate complex tools and equipment, that require expertise beyond what can be easily acquired from user’s manual. This might, for example, include expertise in material science or advanced imaging that is needed for intermediate result interpretation.],

    [Proficient], 
    [Can use fault injections, side channels, and logical tools. Has reasonable understanding of hardware and software. Familiar with security behaviour.], 
    [ 
      - Having a capability to perform attacks following previously developed and available procedures, where possible parameter adjustments have to be described in detail, such as the ones described in user manuals for benches and tools.
      and
      - Having basic knowledge, training, or experience in implemented protocols, hardware structures, security behaviour, principles and concepts of security employed. 
      OR
      - Having enough practice and knowledge to operate off-the-shelf benches and tools, relying on available associated user’s manuals.],

    [Layperson], 
    [No particular expertise.], 
    [No particular expertise.],
  ),
  caption: "Definition of expertise"
) <table:attack_expertise>

#pagebreak()

#set page(flipped: false)

== Types of Attack #text(red)[(from Calliptra)]
#linebreak()

=== Physical attacks #text(red)[(from Calliptra)]

A physical attacker has full access to the electrical and physical components. This includes access to interfaces, connectors, and ports of the SoC/ASIC in which Caliptra is integrated without restriction.

Invasive attacks that involve de-packaging or delayering of the SoC/ASIC are out-of-scope. Non-invasive attacks are in scope.

- Fault injection attacks : _Counter measurements - as strong recommendation_
- Power and electromagnetic analysis attacks : _Counter measurements - as strong recommendation_

#pagebreak()
#set page(flipped: true)

#figure(
  table(
    columns: (0.3fr, 0.5fr, 1fr),
    align: (x,y) => {
      if y == 0 or x == 0 {horizon} else {left}
    },
    table.header(
      [*Attack*], [*Description*], [*Threat model scope*],
    ),
    [Electromagnetic – passive],
    [Attacker observes the electromagnetic power spectrum and signals radiated from the product.],
    [
      -  Includes all attacks at all frequency ranges, including radio frequencies, infrared, optical, and ultraviolet.
      - Excludes attacks that require removing the package lid.
    ],

    [Electromagnetic – active],
    [Attacker directs electromagnetic radiation at the product or portions of the product.],
    [
      - Includes all attacks at all frequency ranges, including radio frequencies, infrared, optical, and ultraviolet.
      - Excludes attacks that require removing the package lid.
    ],

    [Electric – passive],
    [Attacker probes the external pins of the package and observes electrical signals and characteristics including capacitance, current, and voltage signal.],
    [
      - Includes both analog attacks and digital signal attacks.
      - Excludes attacks that require removing the package lid.
    ],

    [Electric – active],
    [Attacker alters the electrical signal or characteristics of external pins.],
    [
      - Includes both analog attacks and digital signal attacks.
      - Excludes attacks that require removing the package lid.
    ],

    [Temperature – passive],
    [Attacker observes the temperature of the product or portions of the product.],
    [
      - Excludes attacks that require removing the package lid.
    ],

    [Temperature – active],
    [Attacker applies external heat sources or sinks to alter the temperature of the product, possibly in a rapid fashion.], 	
    [
      - Includes all temperature ranges (for example, pouring liquid nitrogen over the package or heating the package to above 100$degree$C).
      - Excludes attacks that require removing the package lid.
    ],

    [Sound - passive],
    [Attacker observes the sounds emitted by the product.],
    [
      - Includes all frequencies.
      - Excludes attacks that require removing the package lid.
    ],
  ),
  caption: "Attack types"
) <table:attack_types>

#pagebreak()

#figure(
  table(
    columns: (0.25fr, 0.5fr, 1fr),
    align: (x,y) => {
      if y == 0 or x == 0 {horizon} else {left}
    },
    table.header(
      [*Attack*], [*Description*], [*Threat model scope*],
    ),
    [Debug and register interfaces],
    [Manipulation of externally accessible registers of Caliptra.],
    [Includes all buses that are accessible to components external to Caliptra, including @JTAG:s.],

    [Software interfaces],
    [Attacker invokes software interfaces that are exposed by Caliptra to external components.],
    [Includes all externally exposed software interfaces from both non-RoT firmware as well as interfaces accessed by external IP blocks. Includes exploiting both design and implementation flaws. For high value assets only (see next subsection), the attacker is assumed to fully control all mutable code of the SoC, including privileged Caliptra mutable code.],

    [Side channel - timing],
    [Attacker observes the elapsed time of different sensitive operations.],
    [Includes attacks where the attacker actively stimulates the sensitive operations while timing.],

    [Cryptographic analysis],
    [Attacker observes plaintext, ciphertext, related data, or immediate values in cryptography to overcome cryptographic controls.],
    [Includes all practical cryptanalysis attacks. Assumes NIST-unapproved algorithms provide no security (for example, SHA-1, Single DES, ChaCha20). Assumes any cryptographic algorithm that provides less than 128 bits of security (as determined by NIST SP 800-57) provides no security.],
  ),
  caption: "Logical Attacks"
) <table:logical_attacks>

#pagebreak()
#set page(flipped: false)

== Interactions #text(red)[(from Calliptra)]
#linebreak()
The Caliptra Core blocks consume the Tc and Tcw trust level components. This boundary includes crypto accelerators, hardware key sequencer, key vault, Caliptra microcontroller, ROM, and subsystem interconnects. The Caliptra Core provides deterministic Caliptra behaviour. Caliptra Core interacts with components in the Tse and Trs trust levels; while Caliptra Subsystem abosrbs the Tse functions.

== Assets and Threats #text(red)[(from Calliptra)]
#linebreak()
Assets are defined to be secrets or abilities that must be protected by an owner or user of the asset. Ownership means that the owner has the responsibility to protect these assets and must only make them available based on a defined mechanism while protecting all other assets.

An example of when an owner must protect assets is moving from secure mode to insecure mode. Another example is moving from one owner to another. Before moving through these transitions, the owner must ensure all assets are removed, disabled, or protected based on how the use case is defined.

#pagebreak()
#set page(flipped: true)


#figure(
  table(
    columns: (0.2fr, 0.2fr, 0.25fr, 0.2fr, 0.2fr, 0.2fr,),
    align: (x,y) => {
      if y == 0 or (x in (0,1,2, 3)) {horizon} else {left}
    },
    table.header(
      repeat: true,
      [*Asset Category*], [*Asset*], [*Security Property*], [*Attack Profile*], [*Attack Path*], [*Mitigation*],
    ),
    [Fuse/OTP high value secrets],
    [UDS Seed],
    [Confidentiality and integrity],
    [Expert],
    [Malicious manufacturing spoofing of UDS Seeds],
    [UDS obfuscation with class RTL key],

    [Fuse/OTP high value secrets],
    [UDS Seed],
    [Confidentiality and integrity],
    [Expert],
    [Invasive attack (fuse analysis)],
    [Shield fuse IP],

    [Fuse/OTP high value secrets],
    [UDS Seed],
    [Confidentiality and integrity],
    [Expert],
    [Boot path tampering while retrieving UDS values],
    [UDS obfuscation with class RTL key],

    [Fuse/OTP high value secrets],
    [UDS Seed],
    [Confidentiality and integrity],
    [Expert],
    [Attempting to derive die specific keys by knowing UDS],
    [Confine unobfuscated UDS and subsequent derivations to key vault],

    [Fuse/OTP high value secrets],
    [Field entropy],
    [Confidentiality and integrity],
    [Expert],
    [Malicious manufacturing spoofing on field entropy],
    [Field entropy obfuscation with class RTL key],

    [Fuse/OTP high value secrets],
    [Field entropy],
    [Confidentiality and integrity],
    [Expert],
    [Invasive attack (fuse analysis)],
    [Shield fuse IP],

    [Fuse/OTP high value secrets],
    [Field entropy],
    [Confidentiality and integrity],
    [Expert],
    [Boot path tampering while retrieving field entropy values],
    [Field entropy obfuscation with class RTL key],

    [Fuse/OTP high value secrets],
    [Field entropy],
    [Confidentiality and integrity],
    [Expert],
    [Attempting to derive die specific keys by knowing field entropy],
    [Confine unobfuscated field entropy and subsequent derivations to key vault],

    [Fuse/OTP high value secrets],
    [FW authentication keys],
    [Integrity],
    [Proficient],
    [Glitching],
    [Redundant decision making on critical code execution Error check before consuming values from fuses Environmental monitoring and protection],

    [Fuse/OTP high value secrets],
    [Versioning information from fuses],
    [Integrity],
    [Proficient],
    [Glitching],
    [Environmental monitoring and protection],

    [Fuse/OTP high value secrets],
    [IDEVID CERT chain],
    [Integrity],
    [Proficient],
    [Glitching],
    [Environmental monitoring and protection Error check before consuming values from fuse in various ways],

    [Die unique assets],
    [UDS (802.1AR Unique Device Secret)],
    [Confidentiality and integrity],
    [Proficient],
    [Software reading actual secrets Side channel attack to infer secrets],
    [Secrets locked in key vault, not readable by software SCA protections],

    [Die unique assets],
    [CDIn (DICE compound device identifier for Layer n)],
    [Confidentiality and integrity],
    [Proficient],
    [Software reading actual secrets Side channel attack to infer secrets],
    [Secrets locked in key vault, not readable by software SCA protections],

    [Die unique assets],
    [IDevIDPriv],
    [Confidentiality and integrity],
    [Proficient],
    [Software reading actual secrets Side channel attack to infer secrets],
    [Secrets locked in key vault, not readable by software SCA protections],

    [Die unique assets],
    [LDevIDPriv],
    [Confidentiality and integrity],
    [Proficient],
    [Software reading actual secrets Side channel attack to infer secrets],
    [Secrets locked in key vault, not readable by software SCA protections],

    [Die unique assets],
    [Obfuscation key],
    [Confidentiality and integrity],
    [Proficient],
    [Software reading actual secrets Side channel attack to infer secrets],
    [Secrets locked in key vault, not readable by software SCA protections],

    [Die unique assets],
    [AliasFMC_KeyPriv],
    [Confidentiality and integrity],
    [Proficient],
    [Software reading actual secrets Side channel attack to infer secrets],
    [Secrets locked in key vault, not readable by software SCA protections],

    [Die unique assets],
    [AliasRT_KeyPriv],
    [Confidentiality and integrity],
    [Proficient],
    [Software reading actual secrets Side channel attack to infer secrets],
    [Secrets locked in key vault, not readable by software SCA protections],

    [Root of trust execution],
    [ROM FW],
    [Integrity],
    [Proficient],
    [Glitching],
    [Redundant decision making on critical code execution Environmental monitoring and protection],

    [Root of trust execution],
    [Execution unauthorized runtime FW],
    [Authenticity and integrity],
    [Proficient],
    [Modify boot media],
    [Authenticity and integrity check using PKI DSA upon power on],

    [Root of trust execution],
    [Execution unauthorized runtime FW],
    [Authenticity and integrity],
    [Proficient],
    [Arbitrary payload pushed into execution],
    [Authenticity and integrity check using PKI DSA during software updates and power on],

    [Root of trust execution],
    [Rollback Attack],
    [Versioning],
    [Proficient],
    [Modify boot media to host older versions Bypass version check during boot],
    [Authenticity and integrity check using PKI DSA upon power on Failproof, audited boot code implementation responsible for loading images],

    [Root of trust execution],
    [Control flow],
    [Integrity and confidentiality if applicable],
    [Proficient],
    [Return and jump addresses manipulation Return values and errors tampering Stack overflow Buffer overflows Privilege escalations and hijacking],
    [Various control flow integrity measures Secure coding practices and auditing implementation],

    [Boot measurements protected by Caliptra],
    [Boot measurements that Caliptra gathers, stores, and reports],
    [Integrity],
    [Expert],
    [Manipulate measurements AiTM while in transit to Caliptra SoC sends manipulated measurements to Caliptra],
    [],

    [Caliptra inputs],
    [Security state],
    [Integrity],
    [Proficient],
    [Glitching],
    [Environmental monitoring and protection],

    [Caliptra inputs],
    [Mode selection (Boot Media Integrated and dependent selections)],
    [Integrity],
    [Proficient],
    [Glitching],
    [Environmental monitoring and protection],

    [Caliptra inputs],
    [AXI_USER attribute],
    [Integrity],
    [Proficient],
    [Glitching],
    [Environmental monitoring and protection],

    [Caliptra inputs],
    [Design-for-Test (DFT) and Design-for-Debug (DFD)],
    [Integrity],
    [Proficient],
    [Attempt to manipulate RoT execution via DFT or DFD flows to flows that are not plan-of-record Attempt to retrieve device secrets via DFT or DFD flows when product is field-deployed Attempt to retrieve device secrets via DFT or DFD flows while the product is being developed and debugged],
    [Implement scan mode and debug unlock management within Caliptra with the required SoC support],

  ),
  caption: "Assets"
) <table:assets>