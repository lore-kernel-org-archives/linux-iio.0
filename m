Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404614;
	b=Z3dGJj6AxvHv0g2hnrtpKAqQsj+BYflu07gzY6HxNT6KWsHV1GcPZOStP2De5WgXKjpg
	 DV08GGACD6Tfu8TBCTh8bJWeJ1vAeYbHQQh1UMKFjLlaBpgFHh/HzRKgNHP7807FLVONI
	 PHK2gUtq9uigl/V0ZBxDbjdxf+EOHgaw+c9lZUKQPstW83wkIDQ8PrHgfsXO52s3YNVWM
	 SpvTsPJukB6jWk4q7zhHvLTiE28A+odqKXI3Bwjs5OVBqpU13Uf9D8kQ8DgR3kHL2z5CO
	 /E5SxzURg6OzVAx6hp4RxyAKU14NTohFRGyFG7jKSTqNtrz48f/o+s0Dh8+E7AR3mBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404614;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=AAT51JDcTWomO20+cj/yBbIHtsvIsssECqJvgzHcoCk=;
	b=CLofSK1fieVTm2fQYaY9R5n4ez4p+ejxAz78m3UBX9mf9Rwx//JKccFPcQILw1rtDPeD
	 2BdVd6NdYL+Tn+VzNd+Y4FjfnWxmKVCHM/9gVXiYPaWS4uJX31SMjw5lg7Qd6nNGHb5Eu
	 qutzap8JVqlOpaZNkoZGEJLjSCQqsHkaml3ZbzzIzBlp+Q0AUQWzlvYpLUGikBeNG3xIY
	 m/8fS1vQMJ+PJ+1nbhk7KdV+TElPCsVKCkHFpmb0szsgo7b8YD0rtVTKYDMnZe0GZjbeH
	 Ql8mz7nubUiGIdXXOOE4K6Q79aEIdgfTUUnqRJfR2mngjVBbwlf0My5Pn7XXN24TuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=luhfbbiz;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BFB606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 17:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=luhfbbiz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=AA
	T51JDcTWomO20+cj/yBbIHtsvIsssECqJvgzHcoCk=; b=luhfbbiziosLhhKknC
	jw0s55yaybm/vtPm6SreZelhJxkp6ixd+Bek5guaF/TX52eIl95jsnDtlSAn1+bW
	kE+uoTJVxPyLuI9BB4IwYOtTc7I3n8niO20oKT9bg7IO/umDe32YcX0gVx06M5O8
	ny74vYCn8JSpn4cY5/qIWE55E=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H1U+9RJrxwiLMA--.31009S2;
	Sat, 05 Dec 2026 01:15:44 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	giorgitchankvetadze1997@gmail.com,
	dakr@kernel.org,
	u.kleine-koenig@baylibre.com,
	kees+treewide@kernel.org,
	gg@slimlogic.co.uk,
	balajitk@ti.com,
	oleksandr.kozaruk@ti.com
Cc: linux-iio@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v5 0/3] iio: adc: twl6030-gpadc: convert probe/remove cleanup to devm
Date: Sat,  5 Dec 2026 01:15:36 +0800
Message-Id: <20261204171539.2120579-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3H1U+9RJrxwiLMA--.31009S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWfJry8AFy7CF48CF1kAFb_yoW8AF1UpF
	Z3G3Zxuw4Dtr4aga13AF47Aa4Fqrn5CFWjqr47Ww1Sq3W7Cry0qFy8KFW2kasxWa4fC3sr
	WF4rZ3WruFWDCaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1OJOUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QDsjGsS9UDE9QAA3w

This series uses devm to manage interrupt masking and IIO device
registration in the TWL6030 GPADC driver. It also removes redundant
I2C error messages from probe.

Patch 1 registers the interrupt masking action with devm.
Patch 2 uses devm for IIO device registration and mutex initialization.
Patch 3 removes redundant probe error messages.

Compile-tested passed.

Changes in v5:
- Pass the GPADC private data to the interrupt cleanup action and read
  the IRQ mask from it. Thanks, Andy!
- Move irq_mask after pdata to keep the original member offsets and
  place the three bytes of padding at the end. On ARM32, pahole reports
  48 bytes with mutex debugging disabled and 52 bytes with it enabled,
  matching the v4 size in both builds.

Changes in v4:
- Store the IRQ mask in struct twl6030_gpadc_data. Thanks, Andy!
- Use devm_mutex_init() and check its return value. Thanks, Joshua!
- Wrap the commit messages to 75 characters.

Changes in v3:
- Add details to Patch 1's commit message.
- No code changes. Patches 2 and 3 are unchanged.

Changes in v2:
- Use devm_add_action_or_reset() instead of a goto error path.
  Thanks, Jonathan!
- Convert to devm_iio_device_register() and drop remove().
  Thanks, Jonathan!
- Drop redundant dev_err() messages after twl_i2c_write_u8().
  Thanks, Andreas!

Wanhui Fu (3):
  iio: adc: twl6030-gpadc: use devm_add_action_or_reset() to disable IRQ
  iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
  iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe

 drivers/iio/adc/twl6030-gpadc.c | 50 +++++++++++++++------------------
 1 file changed, 22 insertions(+), 28 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1

