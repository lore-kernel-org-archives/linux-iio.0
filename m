Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537709;
	b=IeDMa/+4RqTdFZUKrMON9kotZ1UAhD66+s5bAvEA8MkcxRPmTAz7SFz7H2nGxkcSTdoD
	 Nezos/4xntr6Y9sRR2SV+rmOpITcXNoIoSOO7pGINvjqkyBjnzSCGijVil63lIvaPsWcN
	 YDGTZ9Py38FpNBdfJtqQym6M19YvFFP0icSOMTbk+o4AbdhJYCvivV8E+ou+epKdnjKGF
	 DhIwFEEKG6OaIqiFWhh4l1uLrEkf09/nYr/LnLFN1Sr9n64Z5ISs8enZYQWCoO2pWqYV4
	 GWKZ3vs/QLdtCfXVJZ3b/EnFVhMAE7BO0zsyfsHnpiPnFKCcVYCFKiWaSdSlrBXFb+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHvTj06RtZUnMMVmZbAduUNu7MbLEeoz7QiTlXEyCUw=;
	b=GHemIjqAHc9feWJr8qBDZH2DV8cTqOKT1Op1RM/qwqNKAlmyR761V9PV7aFK4sZ02SnN
	 qAPFn0a5gXnySfCB2VcdB68LJjjVzGwuTcgZieI37sz4OGIctC7Az54Y6nzpI97iQd1CU
	 LmRu0Txm6pHUGGaFHUWLlNDTKgGP0F0Otvdud9F7Y405D7L5cXnFVBCh2isZXk2IACcvT
	 5kZp+3bz8lrZ/6Jd7Xfvu3QYBFaczdCkOv2WIEmX20UyY/wcAbGkgUy+EA1+LqgDrblo/
	 XETAYanfX8l1WfkMRkNuInRBzPDf/UqMWv+kLGZ+WKcCpSaskeVD+NSWt0++Lxdho8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egQ4iblm;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FA2606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 09:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egQ4iblm
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1d46385cc95so3253003c88.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 01:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537708; x=1799142508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHvTj06RtZUnMMVmZbAduUNu7MbLEeoz7QiTlXEyCUw=;
        b=egQ4iblm0LvvG2pKG7lqMpwxxwIlpj9+9o+VG/NOG8MTfFNXhBRiBgWAY5OuaxITpd
         aUqtCIbzNndLMwHjRBDRL506cS8CtiLZ3v7o5lAWtV6P7U1gwzbcM/VHvXvPNixCb9Zh
         3I/zvvPWNDkloB7K0pe3aa6ARBjCX3+xn17dNV+WKxEF8k/gR9V3vOU0vQt1P9RvBd82
         Rz8WPhs4B6JQIRuXoMhQa9PDNWhPoHfNLEq0iJ9mDZzUetA8e4tI4pyNGsCxAzUNbeg/
         0g8TVTpdxdzzE+g2bpbpPfD/4+MB9oO0Hc3ICDzaNLZ45EGWZFNQSsMEa8J9z/N2Z5d5
         +vsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537708; x=1799142508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHvTj06RtZUnMMVmZbAduUNu7MbLEeoz7QiTlXEyCUw=;
        b=22H1ceGIfJYxKULcItqY0NyK6UzXtTHWiG4KbxN9WX0C/yGxZ8mZpSkINGqGReRImO
         lus6mHS8Zu3RoIjKsb/F6a9OvwzfBXqEmza1Xqae4CJ+T6sxFl+AYOwRw0TUY4z8nPPA
         xo6l+bHNS/CADzyopVt7q+u6bY44j3MfX/kOa0NcPpzx29IbehKMS96tVw019coXgVgq
         JGPauBXXgKF09r9ce+B9dL4ap1DsEonLgY2DLvO+QQIDC0o4S8XU2eaiAPB0N3caBwk9
         j3Lwkmfy0GxtZHNWoBsfYsQi1vYuFhuOkM9Pfaa83eAqcy4pDrKH+xmwDuM03X7FEWAY
         Cpdw==
X-Forwarded-Encrypted: i=1; AL+hErFAC2KjeZ6phGJIMh/E1aQm2r8SXWb2O7CgyKlq+IlisioKbmSaqpXRbTKWgA/aTK3VyFBND4Pg6tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbS8x9o754qdZfk33/AlMdgXd3HDXdnY5fl/zUD2usGrkkm8OC
	4bj07HyppRyF8enxaOGuN+BiI0jUrELk9CUqNSvj6g27/S+J7vvDrAhk
X-Gm-Gg: AZFdTZdK+LRIyIe33kL+iPzaDMQ4+N1USjEySUJQucAYqdVtEEjctK+1akHVEhBcLGs
	oZjG+p6IuCD2LdnnZYI73M3crmBSeCY5e6FJEE+925An1ePJ2TJNBvyHoA2nmnHi2XA7guKEsu4
	T73oD8z+qPF5OQyDIB7AVN35F2XQetJTNWf56c1U2woXxBi8wrWpM25dvcsJNLjKlOa57nvulnL
	ZKt04P9VROd0rzPwIoAvUUjKZCH14h3Fpt9EwdcIEnjj7nWGr60E1xnY0Y2G2Ct7e85aIZW51Xw
	t8dYwyScXqKUinzcykZx7xhhMtjb33912VAwOJq8rm4MoELndGALW/xZSM577MD4WLKcmFOUqBS
	UrL8Ex90StExRzmuJXOgeICrx2SWpPvcVN2xucqUkH+t0GZqMS9K1vzaI7lOCWFS3MDcfqd3z4M
	uQAaMAkcvHq8KV5BWqPTOW4fPCtXG1kyjLjAUAgtQYq1nz0Tn5oW7PyDlt2/4EZDPXtkFV2dKa+
	OFWonIVFOBZpZuLq9ihTFZQlDjadt2wLCI4rHvdjabh8i2enRrBnC5NzCgDqWXAGJLM0RLuPQIp
	0jj4c32BKI27oK9XSGEEfpg+bUAb+GkM5eeNX5WUl80Jznfdt0PGMV4f+BfMysK+pV73EBrR15s
	9v/eWXqgh95PEzD0HYv09oQ==
X-Received: by 2002:a05:701a:cc4b:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1c9b8186185mr22498218c88.17.1798537707419;
        Tue, 29 Dec 2026 01:48:27 -0800 (PST)
Received: from not-op-Victus-by-HP-Gaming-Laptop-15-fb3xxx ([2409:40d2:54:87a2:b8ce:da1f:a9b0:f8c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102560134c88.11.2026.12.29.01.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:48:26 -0800 (PST)
From: Akshat Chandra <notmissinge@gmail.com>
To: jic23@kernel.org,
	linux-iio@vger.kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Akshat Chandra <notmissinge@gmail.com>
Subject: [PATCH v3 0/3] iio: chemical: add support for SGP41 sensor
Date: Tue, 29 Dec 2026 15:17:53 +0530
Message-ID: <20261229094756.105166-1-notmissinge@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The SGP41 is a gas sensor used for air quality monitoring by sensing
VOC and NOx.

This driver follows the approach of exposing raw VOC and NOx signals
to userspace, where the gas-index algorithm can be applied.

Temperature and relative humidity compensation are supported and can
be configured through the driver's IIO attributes.

The SGP41 is similar to the existing SGP40, but requires its own driver
for the following reasons:

- It has a dedicated conditioning command that must be performed before
  raw measurements.
- A measurement returns a 6-byte response containing two raw tick
  values, each with its own CRC, rather than the SGP40's single value.
- It supports both VOC and NOx measurements and requires the heater to
  be powered off after use.

The series consists of three patches:

  1/3: dt-bindings: iio: chemical: Add Sensirion SGP41
       Add a dedicated Device Tree binding, including the VDD supply.
  2/3: iio: chemical: Add support for Sensirion SGP41
       Add the IIO driver for the sensor.
  3/3: Documentation: ABI: Document SGP41 IIO attributes
       Document the driver's IIO sysfs attributes.

Changes in v3:
- Added runtime PM with a 1-second autosuspend delay.
- Improved the error handling of the driver.
- Cleaned the code and fixed indentation errors.
- Replaced remove() with devm_add_action_or_reset().
- Used additional devm-managed APIs for resource management.
- Added documentation for SGP41 IIO attributes.
- Initialize the CRC8 lookup table only once using DO_ONCE().

Changes in v2:
- Split the binding and driver into separate patches.
- Added a dedicated Device Tree binding documenting the VDD supply.
- Updated the driver and patch descriptions following review feedback.
- Fixed issues in the driver.

Link: https://lore-kernel.gnuweeb.org/lkml/20261115055941.362185-3-notmissinge%40gmail.com/

---

v1: https://patchew.org/linux/20260831151235.64076-1-notmissinge@gmail.com/

Akshat Chandra (3):
  dt-bindings: iio: chemical: Add Sensirion SGP41
  iio: chemical: Add support for Sensirion SGP41
  Documentation: ABI: Document SGP41 IIO attributes

 .../ABI/testing/sysfs-bus-iio-chemical-sgp41  |  38 ++
 .../iio/chemical/sensirion,sgp41.yaml         |  48 ++
 drivers/iio/chemical/Kconfig                  |  11 +
 drivers/iio/chemical/Makefile                 |   1 +
 drivers/iio/chemical/sgp41.c                  | 570 ++++++++++++++++++
 5 files changed, 668 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
 create mode 100644 drivers/iio/chemical/sgp41.c

--
2.53.0
