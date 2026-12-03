Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259065;
	b=V70aveR/VXlf1alocAYHUsL9VI933OlfrIGJ3JSlLoqO7yP1gKQAeb5JeVJehsP5XcEz
	 FPlnn33+rxoWyPVO+2HvCWDQI3hKHPUfRXpnvO76DZfSdFUXPrwIOuRGCd2pRFw4R3D3w
	 0z8rGbfHW00w69DZh7UeqIKhLc2gIBa8t7TUJvc4xDQDvSmyUY+idJBlym+GbvM0IogSi
	 SaYH5Dk/c76xzGWqjYfm0C1lv3tvSWqI3jE1a+Ez7uNKd2UXRWXl7r5J4qxV5kBMgi+iC
	 JuQooTej32fjPZJafLmttQ2BRzvFGEe9waV+NfNIm7cg3Z04afBaV/6MxU1aGihqU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
	b=S6e7dzdwnWcdcy09pfIuu1d4usRYEpbSV8LioB2LFSOy4GBWHEjkZ/zywK2LVrwFVKnD
	 4obuGPhWZpHbAt0bODXJowY5L7eqMi8SWn7Ufs5kvKFTa3mdLcKWwIlxjCof4g3FkUdbM
	 cucRsTL3djiDS2iNE0Vh7Z7gES78VQCFvqEU4lAPlZ5Me3cV+F7TSsCvMwmpmk3dI2MLc
	 oz9Xboq6MJKHlafN1b5mPHl4dn1CPszmCwOAUpqHHRcdGEmSkuyVZObR+rNx3QHGmS74/
	 2pIXETwh9RFuzmxXE0/0qO/3L4+5vNnkK23/fz1nH1YoSW6EQ/c0UL6D6BMUVFgrQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJTHZY5c;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFF4606A330
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 00:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFF4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJTHZY5c
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b563e32936so9407978c88.1
        for <linux-iio@vger.kernel.org>; Wed, 02 Dec 2026 16:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796259064; x=1796863864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
        b=RJTHZY5co+gukg7nZrg2TjhJ/VBO4I/KQtccZaulPFyMqL6KX57HegelyV1Y21Dj7o
         aNju9YsHD5hF97noJLhh8nbzp0YlQixkqN6qeik62YARqKlxRPBmAvt1oh1xsZtkXdf7
         xDrTQBsdSxvxpVElz4wlj4paKYv6Ie+XxJSlq+FrnTJFZQC55qit3YDoF8+vmqjJf20i
         doNsJWVpU+W+joAIAzozwoKagFQk7UHMX2imQMJkie/qqznUP8r5VqYy/NnecxBbAhGM
         mmOSVkHARKmBSRKB5JBsya2HHDhpunGSLld21/2u3iJE1ArIfOFc6U9CARXs2FoOvPD1
         zLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259064; x=1796863864;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
        b=PIBuPHtQ1hlKiEuGu9BfAsCtinht8CUo+cSF+XZI+LzJnvX+4IU7d578aJ9eNMWwoH
         EeM19UR/8fV0xwieEXICUHksAP0GXZ/T+cYbKsdmR4h7IjQKltsyuBp1WAD1p26Tmus8
         Q4Y5jw4PcBN4vCI9DmEuGuwiy9bZ8gxe6ADlp4FIRaAWFJVfH5ut/AMvBcK0vYoPTh2V
         GIcOaSHV33HHZE7hiAnFA0IyDGIqSIspiYAPuFD/uHGXqr6Lv+tFFchwvkEBtAfYev2B
         kvRN7BqKC0a0mMAF3aC8eMheu5vV536OMrKccd/0HjHsofD9u1GGxt5QTEUZ2Z1qCopz
         agOw==
X-Forwarded-Encrypted: i=1; AL+hErFXbU9gE9artWT75HSKq9XApML8GPNOcnCBOMoVbMicGNWC0UywoThxCE8YORp0UfxBXwFptJQGk10=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lnLK/ZKGz7brZdzTCGxqzWFvnEzP9Pul9JeeDktUOY5rdOSXI
	oGcj5KstJjpuHQV5wenZQBviGxrJqVhVaEgpqUyNPzHu84kWzz+09iU=
X-Gm-Gg: AZFdTZdXA2wnXqZ+T9xgKL2zqe1yrZJH+w/NHEpztTjHzHnutu579tLl609KqFuIMdP
	GyWEfTcN3XVzLzx6MXw+e+Vm/x6GiBmfWFTSHGUsAh4Rp7QElweoAl6+mpgOSGqOawaDT2m9CYQ
	IWh3YPuEkQAeFOKN2XXH9nKE3pVmZLQ0knxOhST8ZtI5iAHcvXn3oeTlyHuD6OHV4FuRtcCfk57
	05FFsIJu+6M6nDAY98jNdykARRqq7DoEwINHiqnYmb/hFosaOBwmQfuC0YrFkfImBqEIrYHgmgY
	VHKytxxPf9Rpqsa1Wj7FbJt1RhwoFOPiNd7xlNVeoF+jB1Ha/Vj0IH+IOObzuQ3MJH8eOfb6yyS
	ZApiUz686MShSfiJ6XYQz62bXpLUQcXiTNFrqN/Gy8HFCzxU1vVpzbxUXHcAZC3BNIji7a22RkR
	duF2wOTs40qm3Gg7Cn6huDoqHl7zMHE2e4tc6b3YpsdGWvYZKXdbpWZbO4S1lP5LnzerkUVYpW4
	OaiWT3QZDBrv01M1xh5XxCMZZFrgjbV73s+dftXZ/SRqOzinUgI0Nlp/AO3WernFVsmi7Uxba8Q
	aMEl467sR4j1rvwvmxdMt2uLOiVOVRHigW4vFA1oxaKCyr3dkjKfecJY+w==
X-Received: by 2002:a05:7022:b0c8:b0:1b3:a22e:b74d with SMTP id a92af1059eb24-1b5569225afmr37728482c88.34.1796259063807;
        Wed, 02 Dec 2026 16:51:03 -0800 (PST)
Received: from ydg-Zenbook-14-UM3406GA ([2001:2d8:822f:1401:ab9f:7461:de8f:c16c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm93787266c88.4.2026.12.02.16.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:51:03 -0800 (PST)
From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Subject: [PATCH 0/2] iio: proximity: Add ST STHS34PF80 driver
Date: Thu,  3 Dec 2026 09:50:53 +0900
Message-ID: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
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

This series adds support for the STMicroelectronics STHS34PF80, an
infrared sensor for presence and motion detection.

Patch 1 adds the devicetree binding.
Patch 2 adds the IIO driver, which exposes the ambient temperature and
the object temperature over I2C.

Presence and motion detection, the interrupt, buffered capture and SPI
are not supported yet.

Tested on a Radxa ROCK 5B+.

Donggeun Yoo (2):
  dt-bindings: iio: proximity: Add ST STHS34PF80 infrared sensor
  iio: proximity: Add driver for ST STHS34PF80

 .../bindings/iio/proximity/st,sths34pf80.yaml |  86 ++++
 MAINTAINERS                                   |   7 +
 drivers/iio/proximity/Kconfig                 |  11 +
 drivers/iio/proximity/Makefile                |   1 +
 drivers/iio/proximity/sths34pf80.c            | 369 ++++++++++++++++++
 5 files changed, 474 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
 create mode 100644 drivers/iio/proximity/sths34pf80.c


base-commit: 92c9d64c0cf749c8369403a32630562f0e855a6c
-- 
2.53.0

