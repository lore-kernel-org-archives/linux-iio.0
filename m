Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619055;
	b=pZIlptJ52C01KP4xqvjZaElY7kftJUfQLPf3Wj5gxz25dRH/uFMq4ZTtgZ41uTBycCeX
	 YbmEf5c0cChuKUq7yKVlcNYfHDHSqblpGQ0dNbc1Pvf3PMQ5v3v6itX58QYP1lOJnh3bv
	 lLgP1b029mLvROEARNybXEhmyVJn9+x8xyviJtQ4WHuNZ3yUnQ0aSc1A/3TOO2RIPzXfM
	 Ubn4f3Gbq7dvPc30YaXqt+bjKiij2fOlRInJKMXvz64OzeIZDLzY9pG9EPsUwe7NYyqBC
	 Tv1f5yQN1kqyTj1M5xaLSADqIO5iMA/QnK62V8iJcFqNp/6cTElw5+iupZyZT8Y1EeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
	b=IzeCePEe1dmSDeF0Ia6dTkj/XlA/ATI+SZFIwAbDX0Ts3LiigAYVtWaLslFUMUkECukf
	 /HUVuwhfVF9S1GRG9acmRrLOBOTUyLJyKx2s58Ow0kPaKBI8mccgnQ5c7r9GhCGKNL+jR
	 g2OII1WWcw5kxF+/rRdFH81Q5tzDakiqYCGXDwrqb7QbNhiBSKPL3NOK7d7ZMGdpDIg89
	 639xn2xbNyetgLe+Ua+6VAaYAgfb++v7tEK/cZoU9IqlOLZS2V21dY1IgqNoUESdV11DW
	 NRYaPaMjeqWpXOkHFHPXaF7TfLzvO3XqL2OjyjIQ7HHv7+Hcot9kuERp6DVZ0ZIjqPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P59Rf5yF;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54764606A335
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54764606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P59Rf5yF
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f738ca2b60so37120135ad.2
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619055; x=1799223855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
        b=P59Rf5yF+moYcYM4vT2Wz9pqC5SUA/2e/61id4YUMGSFCarOxerHwHuy2c6h4bLRR2
         W+qy+UcLdLMqETBfa0/s11ajmxyTA+RTldnpzwZFhnQtILzKoZsoH6l4X1bSOkqbu25F
         jgQzkR5vylocSShJNhrLj0nrdPr0J05ryCpP3JaqWy+qF0f6nP88vOU0PDmd5oDDhJfd
         LiMHdpSfCI89XCffifV+KuvkwDr1QoqFNLSACQpOqBRsU5/nph7Va41auPQN5sH/Ls09
         yKKle0VBsIa6m0aSZoMPGZeXfhCCscQLbAIKIc+JfigmWVgUtAYpWQPYqSjBtPs18aMQ
         y5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619055; x=1799223855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
        b=D07/XGet+l8r/a358oFO951fFc4bw/53xMUBx3cA/70oDWvM1CYheRN3Ww5XYtFTYy
         jN+50EM1thhtpgBKarOa/HFbue1xGg6hNeJZ/GaBGUaHh9LVSXmJTXnEUm+D7MAxIAag
         FQj4c6GPjEovUv8OoLXXgGNVMIKQHChwJpJ+CNnjUOpvxXXn4ujMKI8OE4FkRrr3QJCM
         y+0z/3A8oLAgu2WltPdIe0Zj5xnrA2cWAq4w0dhDjlYrubDv/my7esvvMw5P/4hE/7pc
         3bcdzKI7iXud7ymzhwn5fbQVhU+R1riDgCyroCYcvkJiC9mqJUA2hNeP6Q/bFJkVoN/3
         OWWQ==
X-Gm-Message-State: AB4q+uF4VDSZEyb8Ar7rmYKOmv3SAUlTx3DD990fAfFFvxSY51WBto1T
	KNp9dZQOCxqW8qMplMo9GhxMkZ8wzoNcmtUJOd2tI6lkDP0GRR0ymp75
X-Gm-Gg: AZFdTZcH7wYTUdAIplpY9R4vHV99c5vp/55ub+SI+G92N1lm4GyENwMuqduytjsSjon
	jPAtm3yL3fO96CxBfXGgIKTj/tqgRt3P/AJ9unjPVJxmnD77mM7ndiDckikeRzNUiS+7vT1fvk2
	1pplcA/8FmJBACWUu+wTNm92JS9kxeiMksFlykRD1D6bAg2K0h8IvU0iHo+UBDPd8Nfyl3UxYUK
	nU0J1aCQH+mgz+Hv08stfgZZ8WABZn+w8rWQ6Lu7yRx3Ub9/5Xphp+pNNvcz78HR9VXjKM8iA/6
	D2x4v6EdzYxpHGlanNBvp1v0VVDC80d9SdzM8KKnRJdt10QESH2p7voL5stLulu3NqUCcDfVpyx
	9xNGVx9LXhT47IGnsu9nQhdvZ6F9eZxQMXmFPVdYSgT+N+oadTOtkawC9b8zYfPRrgZQ5M5bJaA
	YtXKY15TrCL2lAkwWnONVn5C3Vwi5f9wUfV9NW1Sez17UtZCbHk6snlZ72Al7lx5L8NFWjZNzMa
	LWJOJZJTmbXaK3/D2GnqVPyWsozKJZXGnNbuNnykoS/QIS1TXFwYqDTqNWsFkn4w8RIkAF1lJfv
	QpWs+giz5hhlLcVhlKoskg+oyvRIzW339UETl0BRV9QcegwLbyf4nruS8BTUqes1B0n8rP9WXUZ
	k7rviiNmQXecfKuDQOm115w==
X-Received: by 2002:a17:902:f687:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f77237ad7emr184088425ad.17.1798619054489;
        Wed, 30 Dec 2026 00:24:14 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/12] iio: bmi088/bmg160: add trigger support and configure interrupt pins
Date: Wed, 30 Dec 2026 16:23:21 +0800
Message-ID: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds triggered buffer support to the BMI088 accelerometer and
extends both the BMI088 accelerometer and BMG160 gyroscope drivers to
support either interrupt pin, configurable active-high/active-low
polarity, and open-drain output.

For BMI088, patches 1-2 update the DT binding for edge-triggered
interrupts and document drive-open-drain.  Patches 3-6 clean up runtime PM
on probe failure, add data-ready trigger and triggered buffer support, and
handle INT1/INT2 selection, trigger polarity and open-drain configuration.

For BMG160, patches 7-9 update the DT binding for falling-edge interrupts,
interrupt-names and drive-open-drain.  Patches 10-12 factor out trigger
setup, add INT1/INT2 selection, and parse trigger polarity and open-drain
configuration.

The drivers keep the existing behavior when interrupt-names is absent
(INT1).  Both drivers were compile-tested for arm64 with W=1, the series
passes checkpatch --strict, and dt_binding_check passes for both bindings.

Jun Yan (12):
  dt-bindings: iio: accel: bosch,bmi088: fix interrupt trigger type
  dt-bindings: iio: accel: bosch,bmi088: document drive-open-drain
  iio: accel: bmi088: clean up runtime PM on probe failure
  iio: accel: bmi088: add data-ready trigger support
  iio: accel: bmi088: support INT1/INT2 interrupt pins
  iio: accel: bmi088: support interrupt trigger type and open-drain
  dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge
    interrupts
  dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names
  dt-bindings: iio: gyroscope: bosch,bmg160: document drive-open-drain
  iio: gyro: bmg160: move trigger setup into a helper
  iio: gyro: bmg160: add INT1/INT2 interrupt pin support
  iio: gyro: bmg160: support interrupt trigger type and open-drain

 .../bindings/iio/accel/bosch,bmi088.yaml      |  13 +-
 .../bindings/iio/gyroscope/bosch,bmg160.yaml  |  20 +-
 drivers/iio/accel/bmi088-accel-core.c         | 267 +++++++++++++++++-
 drivers/iio/gyro/bmg160_core.c                | 234 +++++++++++----
 4 files changed, 466 insertions(+), 68 deletions(-)

-- 
2.56.1

