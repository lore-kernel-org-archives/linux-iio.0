Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913264;
	b=OQkYMCETq01hqjOkfOXMSOiElquaREhf98K7GtckqSbbElaHEUjZQJI055zNVDMyFLJS
	 sD+rxYQe8jqeFCsC31HU7tvs8GAavjH0YaNjFIUcf5lYhPge8sOoyleOPqgDos1CPjGp2
	 c3uR1fop2ITljMxy03fmn4aOCPNPn0jm2sRMmenWlQIfS80U92ExwRlLfELwMSJfDsvB1
	 fKjcPVlrABD7kfIWU8tt2IxNYzHWjyzQ77bulEDLmmhE3OA0+ns99daq2p/4FhEQiLQio
	 QmxHflWbaxte3qPkSMpAuiYai2xaSUxYLZ56OGCVXbMvOfo0/KPiSkxRoKL/50S/ikA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913264;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Tqrag2qM6wO8+o2anr+Ig7Kl359ZDLqsdrzoWkuh0Kk=;
	b=ugRMtSkLWU6JKe6o2ssbx+IxJXlnMoo9YXAaiAYGNoHHINKc+1RRtBo1t3qVSZ8OKgKf
	 +ZnnQQiGo72XLjGJO22vaPBc2+iwqt+ju2Lyj0H7HSEemjUf6p38tsC55NxUxOfKX1NeM
	 qdtfBVihThTIcSsrp1IbQ5cw1xlxBbPrbHU+j4pm/1oJSCakGOICYwwyRgWWQtcxq74Cq
	 4UmHNhLuCZRdVcwTWQm+b4HQ9me2xq+IrfqPKk7wBvGm4r/rItSHvbWKEniSzZu4aHuEH
	 f9kEg04ER76fe8gPc7znBpEXNXcwTIIAFpELexw9DAQZIyua1P+J8FFadAboPUn/Yfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=IG9PrmgV;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD41F606A31A;
	Thu, 10 Dec 2026 14:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD41F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=IG9PrmgV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796913263; x=1828449263;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=rnxpu5gT1H4l21+L11MGvQlbhAMldzSnzwMJjRTUwvM=;
  b=IG9PrmgVeBoRK63bYsUfAyzmttofL9W+FydMkr+7fPLKz/5gPfEjRO8l
   lyd9tycJeVdEJ7G0l9/YLsGSABNeAP47vBbmPJpY+M1MMQaNWrnlUU1RD
   YNH2Dq0Ab71pkBBis8KLqUtNtRKvp3/e9AefvGVETzElNy3dqmP5XJ92m
   UWppOxI5jdBUqy6MTPj+Uz+6Vz8HQsefiHivgUmBPEXp+XVJn63yRXGIX
   89LlnuLFHCbP3KjyDkuqN2GVBgQdUecDUOwM6sC+m19QiKaMvqMfBugnE
   WWGNuqZkPJ5sz137HtVnm3I8q8oczX83WLaKlCESUdk8VdYHcL0EDdYSy
   A==;
X-CSE-ConnectionGUID: 6LFyRQb1Qva7TCOjY5KeNg==
X-CSE-MsgGUID: ytxjymdQQw2UXIjM0kpA8g==
X-IronPort-AV: E=Sophos;i="6.29,90,1794898800"; 
   d="scan'208";a="234749596"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:34:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 07:34:22 -0700
Received: from [127.0.1.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 07:34:18 -0700
From: Ariana Lazar <ariana.lazar@microchip.com>
Subject: [PATCH v6 0/4] Add support for Microchip PAC1711 Power Monitor
Date: Thu, 10 Dec 2026 16:34:04 +0200
Message-ID: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFy4GmsC/23QTW7DIBAF4KtErEs0w6/JqveousAD1CwSW7iyW
 kW+e7ClBCny8sF8jxF3NseS48wupzsrcclzHm81mI8To8HffiLPoWYmQGhwgHzyhBaRB9l7Cl4
 BpMDq9FRiyn9709d3zUOef8fyvxcvuJ3uHQioXx0LcuDOGqdclEYa+3nNVEYa8nSm8cq2nkU8r
 QErumZFtQZcT9uNk3RkZbMOXLOy2pBShwCy70Q6supl65RtVm3vxiRVsN46dbizbhZBNqurtUg
 C6jd4LeK7Xdf1AekL/ViSAQAA
X-Change-ID: 20250901-pac1711-d3bacda400fd
To: Jonathan Cameron <jic23@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
	David Lechner <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-hwmon@vger.kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Marius Cristea <marius.cristea@microchip.com>,
	Ariana Lazar <ariana.lazar@microchip.com>, Andy Shevchenko
	<andriy.shevchenko@intel.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796913258; l=10227;
 i=ariana.lazar@microchip.com; s=20250825; h=from:subject:message-id;
 bh=rnxpu5gT1H4l21+L11MGvQlbhAMldzSnzwMJjRTUwvM=;
 b=VuSzUOnBehbxLGh5wSk2BS4fNHotF3BbERK4IjO2kFN8hbhz4H7rv6pSbxUNaOq2cx57WbZb0
 UNbhGYaODlwBmy/L3l95CXQ2DoFSwzTKqm5XSvwu1RoH5jleAYZ/Bbr
X-Developer-Key: i=ariana.lazar@microchip.com; a=ed25519;
 pk=jmvf1fSxcnzZmXfITM3L94IwutM+wqA1POQHiYyD6Dk=

The PAC1711, PAC1721, PAC1811 and PAC1821 products are single-channel power
monitors with accumulator. The PAC1711 and PAC1721 devices use 12-bit
resolution for voltage and current measurements and 24 bits for power
calculations, while PAC1811 and PAC1821 have 16-bit resolution and use 32
bits for power calculations. The 56-bit accumulator register accumulates
power (energy) or current (Coulomb counter).

PAC1711 and PAC1811 measure up to 42V Full-Scale Range, respectively 9V for
PAC1721 and PAC1821.

Reasons why these devices are more suitable for the IIO subsystem:

1. Hardware capabilities and sampling rates:
   The device is fundamentally a high-speed ADC with advanced hardware
   features (e.g., measuring low voltage over a current shunt, calculate
   power and/or accumulate power/current). When
   configured to sample a single channel (e.g. current exclusively),
   the PAC1711 can achieve sampling rates of up to 16,384 samples/second.
   High-rate sampling is specifically required to enable accurate
   power/current profiling.

2. Future Features:
   The currently submitted version of the driver provides the basic
   hardware interface that could be suitable for HWMON, but later on it is
   needed to introduce features such as IIO buffer support. High-frequency
   buffered data capture is essential for profiling high-resolution current
   consumption on processors, peripherals, battery systems, and industrial
   low-voltage automation.

3. Consistency:
   It maintains a unified API across the entire Microchip power and current
   monitor device family with similar hardware capabilities.

Signed-off-by: Ariana Lazar <ariana.lazar@microchip.com>
---
Changes in v6:
- drop the iio_fill_val_int_64() precursor patch and use the
   iio_val_s64_decompose() helper already available
- use i2c_smbus_read_word_swapped() and  i2c_smbus_write_word_swapped()
   instead of 2-byte i2c block access and endianess conversion
- read only the product ID byte in pac1711_chip_identify()
- enable the vdd supply before accessing the chip
- display energy in J as required by the IIO ABI
- refactor the code to avoid nested branches
- merge the VBUS full-scale and power scale defines into a single set
   and rename the unit suffixes (_mV, _uV)
- express in_shunt_resistor in ohms (IIO ABI) and reject shunt values
   above INT_MAX, both from sysfs and from firmware
- add a helper for the conversion wait time instead of open coding it
- set the register snapshot timestamp only after the registers were
   read, and force a new snapshot after enabling accumulation
- update the sampling rate index only after the refresh succeeded
- drop __func__ from error messages and make them more specific
- resolve coding style review comments (early returns, scoped
   declarations, guard() in case blocks, field ordering, includes,
   redundant brackets and casts)
- align the module description with the file header
- run pahole again on all structs
- Link to v5: https://lore.kernel.org/r/20261103-pac1711-v5-0-71c20101a52e@microchip.com

Changes in v5:
- add get_unaligned_be56() precursor patch in the series
- add iio_fill_val_int_64() precursor patch in the series
- use device_property_match_property_string() instead of strcmp()
- resolve coding style review comments
- cast units defines to int for negatives bounds
- resolve possible overflow in calculating energy scale
- calculate update time based on current sampling rate
- initialize device name when no device is identified
- cast available sampling rates to the type used default by
   read_avail()
- resolve TOCTOU race from pac1711_set_acc_enable() by verifying firstly
   that the new value is different from the one stored in struct
- Link to v4: https://lore.kernel.org/r/20261007-pac1711-v4-0-6ef34d7a7947@microchip.com

Changes in v4:
- fix review comments device tree binding:
    move the reasoning for defining accumulation-source as a DT property
     from the binding description to the commit message

- fix review comments driver:
    add a new patch in the series to add IIO_CHARGE as a standard channel
     type (instead of using custom attributes for Coulomb Counter)
    remove chip_variant from pac1711_chip_info struct
    remove TO_PAC1711_CHIP_INFO define
    use reverse xmas and correct other coding style issues flagged
    use dev_err_probe() instead of dev_err() in pac1711_chip_identify()
    correct sample rate update
    restructure pac1711_features struct to reflect hardware
     differencies
    rewrite defines using unit defines such as  MILLI, MICRO
    add comment to explain sample rate update wait time
    add device_property_present() check where needed
    add porposed function pac1711_get_features_from_id() to be used as a
     helper in pac1711_chip_identify()
    remove early return in pac1711_set_acc_enable()
    protected 64-bit read operations with guards
- Link to v3: https://lore.kernel.org/r/20260909-pac1711-v3-0-dff81003b82f@microchip.com

Changes in v3:
- fix review comments device tree binding:
    remove interrupts and GPIO properties
    change VSENSEP to VSENSE+, VSENSEN to VSENSE-
    explain why we need the accumulation mode as a devicetree property

- fix review comments driver:
    use NANO macro in defines
    use anonymous enums
    rename is_pac18x1_family to has_16bit_resolution
    use more meaningful names for local variables instead of tmp
    use guard instead of scoped_guard where possible
    replace 'Increasing precision' comment from
     pac1711_in_coulomb_counter_scale_show()
    rename pac1711_work_periodic_rfsh() to pac1711_work_periodic_refresh()
    remove ret initialization from pac1711_chip_configure()
    add explanation for background worker instead of polling data in a
     comment
    remove dynamic allocation of the always available channels
    return 0 in the end of pac1711_retrieve_data()
    remove comma after NULL entries
    use FIELD_MODIFY() instead of FIELD_PREP()
    use consistent one line style
    verify length instead of return code for I2C reads
    remove return error code when accumulator overflows
    correct refresh logic and jiffies timestamp calculation
    add mutex in pac1711_in_power_acc_raw_show()
    add mutex when reading power raw values
    correct wait_time calculation
    initialize all struct fields when identifying the chip fails
    handle return code correctly for i2c_smbus_read_i2c_block_data()
    correct power scale calculation to avoid overflow
    change vals type from s32 to u32 in pac1711_init_vbus_vsense_ranges()
    use IIO_ENERGY instead of custom attribute for vpower accumulation
    add more comments to explain accumulation functionality
    validate I2C transfer lengths and return -EIO for short transfers

- Link to v2: https://lore.kernel.org/r/20260728-pac1711-v2-0-609bc026093c@microchip.com

Changes in v2:
- fix review comments device tree binding:
    add PAC1721, PAC1811 and PAC1821 part numbers
    add Vbus/Vsense input ranges in attribute definition
    change accumulation-mode from int to string type
    remove size and address cells
    correct interrupts definition and add attributes for the two
      alerts, microchip,gpio0-mode and microchip,gpio1-mode
    remove microchip,gpio attribute
    remove "vbus" accumulation mode

- fix review comments driver:
    add PAC1721, PAC1811 and PAC1821 part numbers
    run pahole on reg_data and pac1711_chip_info structs
    remove average registers - VBUS_AVG and VSENSE_AVG
    add PAC1721, PAC1811, PAC1821 to features/compatible
    add missing headers
    remove rarely used defines like PAC1711_POWER_24B_RES and use the
      numerical value inline instead
    use ARRAY_SIZE() instead of define for the number of accumulator
      related attributes
    add explanation for bytes length defines
    use spacing convention space after { and before }
    remove pac1711_shift_map_tbl in order to use just
      pac1711_samp_rate_map_tbl and an index saved in struct
    use read_avail() for sampling_rate
    change mutex comment in reg_data
    use fsleep instead of usleep
    use a local __be16 variable in endianess transformations
    add missing error returns after dev_err
    add info_mask_shared_by_all for sampling_frequency
    use dev_info instead of dev_err_probe in chip_identify
    generalize input setup functions into one
    remove device_property_present
    rename pac1711_single_channel into pac1711_chan_spec
    rename pac1711_of_parse_channel_config into pac1711_parse_fw
    remove unneccessary comments in probe
    define in_shunt_resistor as ext_info instead of custom attribute
    use calculations only with 16-bit resolution instead of multiple
     shifting (12-bit registers are left shifted)
    add scale computations based on new voltage of 9V for PAC1721/PAC1821

v1:
- first version committed to review
- Link to v1: https://lore.kernel.org/r/20251015-pac1711-v1-0-976949e36367@microchip.com

---
Ariana Lazar (3):
      iio: core: add IIO_CHARGE channel type
      dt-bindings: iio: adc: add support for PAC1711
      iio: adc: add support for PAC1711

Marius Cristea (1):
      unaligned: introduce be56 unaligned accessors

 Documentation/ABI/testing/sysfs-bus-iio            |   13 +
 .../bindings/iio/adc/microchip,pac1711.yaml        |  169 +++
 MAINTAINERS                                        |    7 +
 drivers/iio/adc/Kconfig                            |   11 +
 drivers/iio/adc/Makefile                           |    1 +
 drivers/iio/adc/pac1711.c                          | 1261 ++++++++++++++++++++
 drivers/iio/industrialio-core.c                    |    1 +
 include/linux/unaligned.h                          |   27 +
 include/uapi/linux/iio/types.h                     |    1 +
 tools/iio/iio_event_monitor.c                      |    2 +
 10 files changed, 1493 insertions(+)
---
base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
change-id: 20250901-pac1711-d3bacda400fd

Best regards,
-- 
Ariana Lazar <ariana.lazar@microchip.com>

