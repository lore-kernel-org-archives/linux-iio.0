Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481442;
	b=BQFw5FQw2wcx04+0jk50bobNhLpXkbCWC51mWowEYTUTcB4M7FeWEgSBdpYkLQB2rF1c
	 pDichHqpOQo7c6fWAe6Z73DXoxC533uLoSUCr7fDOROJeEny3wC2piDlZ/IN06gM3+TKN
	 E0lAawz+A6bKE+Ev9Q9LyGoTwRBfqGWZzKjSm4edXflX5hwXmM77HYEOzE+LuyODcyQvk
	 LZiuDu/CUV+m6uCf7LTy8IY7BJ05bQ6k/f+yuwwzp3PVIsHE4Fg1X3NJXyx1AqVtmHpGY
	 3OPoviNwhYM/+j88wNj4fwkmuPZrNTDQmoqHrTqT3Pf0/ZoT/vN4VqixNfTv1yFxtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481442;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Z19H+Db9ppxppgWEVltFdPxWSCxfXJDOFPOJT6JTX0s=;
	b=wZi22TCUqTVqu8fKUQOY4AKbxYoLQmkGQyQSz2JThtp9MNtfowvlxvZepq8C/wQzk5DD
	 oxsENJi9TrLNo0whEnw0Oxzs9vRHlVo+kSQE4E6TUlSO4TgKJGZyFGS9V2X65FvjAby/+
	 ml5e3a202xzrccJgi021ApPPJFUyzQ0Fzkl3wRT4qamfjmk0JU8Du5MepuRl6NlBwk9U1
	 etoctt5H80U/zTXeiQdiXD/RKqon2d58zo2yTXiMp9VbVZPyXm6E2d6Y6n00SeJ5finuQ
	 KZJUxvvpk1PXDhocjHK4pBkqM5d298Wez7ADLXvSuidu+PEPiejD5KSoNn/fBjsI+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b+Q8q8vh;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92AD606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 14:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b+Q8q8vh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Z1
	9H+Db9ppxppgWEVltFdPxWSCxfXJDOFPOJT6JTX0s=; b=b+Q8q8vhBqgdxhrmhM
	nTsvr1nTSRViyL8/YxSdKWtdkYaaBfwu8bPajome2eyHMARDZQmbrnPKyzBXuTVX
	VGbFMd9CJLTz+U4TBGOX9LUwzYwDLisfZ/rJyT9rYiEvdyU8P17BMd07r4WRu/ob
	TXFQ/xc5CLrMH63hlHNSZAOUs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAnhi9vIRRrxmvAKA--.45164S2;
	Sat, 05 Dec 2026 22:36:33 +0800 (CST)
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
Subject: [PATCH v6 0/3] iio: adc: twl6030-gpadc: convert probe/remove cleanup to devm
Date: Sat,  5 Dec 2026 22:36:20 +0800
Message-Id: <20261205143623.2692915-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgAnhi9vIRRrxmvAKA--.45164S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWfJr4fCr4DCF1fKw1DAwb_yoW8Cr45pF
	Z3G3ZxZw4Dtr43Ka13AF47A34Fqrn5CFWUXr47Ww1Fq3W7Cry0qFy8tF12kasxXayfGwnr
	WF4rZF1ruFWDAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U01v-UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hJE42sUIXINxAAA3+

This series uses devm to manage interrupt masking and IIO device
registration in the TWL6030 GPADC driver. It also removes redundant
I2C error messages from probe.

Patch 1 registers the interrupt masking action with devm.
Patch 2 uses devm for IIO device registration and mutex initialization.
Patch 3 removes redundant probe error messages.

Compile-tested passed.

Changes in v6:
- Add sign-off on patch 1.
- Add Andy's Reviewed-by on all three patches.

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

