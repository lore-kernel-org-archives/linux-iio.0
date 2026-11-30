Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007903;
	b=G8QSQoPrYD9eRRMMRIak6OpG1tfcLrcyzcI7jiCPkuR+67F6gLzAW8HuYyifnuy51VLC
	 3pqAp+ACqcxScPIhnWedJmj1PeiGmxpw98D+V+/0yEoNTj8m8rlu6nI6QLAyPuKPKMLSz
	 uSfevUx7T1M9xHOg+oMcHkY5JT2y2YZRk0aYL+pmOclqfcRAdK3hLRWLniFNSnf6ZOgye
	 D27Ug03TauEQyjyCDk0l2D6/lYPUc2LW7qePhwSHZi3wCEp2y85oESwcy5eRNCF5ua3qq
	 KSuALXTFtLBZd3yEBBqPWW9j30UxFGa9vH9g/ONmOh2Vnmv3Sfgb3z5gKxxG6vGM5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007903;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=g4vRJKtma8cUUMGFbOOtPpr9aiJvCDRIDEInQ7rlg9I=;
	b=QEht1X9R6tq+cA96dkMlwL+W6Zs/VdDflPhXS6AJ/GUl61INbCrZUR7eexF5Zz0EFfEd
	 RmvdXJKi0Rn/snonGjd0AnMJ1Dc8vZdg8MlyK7hFUJxQ03Sg0YTeYHbdgPJ+UIvNjx/Y2
	 xI5v7FbSK4D3oawHSI2U4RKRwPxFpYuiwjqodgu7Mc23s/eecKx+tGBl+BS4DnjujyMoU
	 7qp0VFIWX3ZAVQa1S8H5n0llsuTUkUiknkVYIoALxcxyLssY9HwZSj9zNMiOBwoPgkVYG
	 3NdGj7HDC8bgtWsFTRLmgch4/JEzhCI8SuD/g+BIETVIPnU3rT2OMPiIu9B/cbDX3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eWa9+1+Q;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAF2606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 03:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAF2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eWa9+1+Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=g4
	vRJKtma8cUUMGFbOOtPpr9aiJvCDRIDEInQ7rlg9I=; b=eWa9+1+QvVd8j5nimJ
	ROoguaVpdWXnut1GbJNUUh+x7egD5VGGaOVTrrxW5MJ5cxhA4eBSYQFa9Vg/iQoM
	5O3Gu5iU3SlCkSCsQcVfvmToLMFxrsLXQ5BpKc9GMF5H17NiLc+pju79NyV9JDPy
	xOuS2WsOT3jGM5cFbUNNhH4qE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_6+z5wxrHZAJKw--.61027S2;
	Mon, 30 Nov 2026 11:04:20 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	bhelgaas@google.com,
	giorgitchankvetadze1997@gmail.com,
	o-takashi@sakamocchi.jp,
	kees+treewide@kernel.org,
	u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v3 0/3] iio: adc: twl6030-gpadc: convert probe/remove cleanup to devm
Date: Mon, 30 Nov 2026 11:03:56 +0800
Message-Id: <20261130030359.2144888-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3_6+z5wxrHZAJKw--.61027S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZr45ZF1UXrW7Xw1kWFy8Krg_yoWkAwc_ua
	yFya4xWw1DGF9Ykr9rZF17ZrWFyas2krs8GFn5tFZ0yFn7Xrs8Zr4DCFW8Zr1qvrs7tw1U
	ury5Jr4fCF1IkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUrHUPUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hUFpGsM57VvfQAA39

This series converts twl6030-gpadc's probe error
handling and remove path to devm cleanup, and
deletes redundant dev_err() messages in probe.

- Patch 1 registers twl6030_gpadc_disable_irq()
  with devm_add_action_or_reset().
- Patch 2 converts iio_device_register() to
  devm_iio_device_register().
- Patch 3 deletes redundant dev_err() messages in probe.

Compile-tested only.

Changes in v3:
- Add some details in Patch 1's commit message.
- No code changes. Patches 2 and 3 are unchanged.

Changes in v2:
- Use devm_add_action_or_reset() instead of a
  goto error path. Thanks, Jonathan!
- Convert to devm_iio_device_register() and drop
  remove(). Thanks, Jonathan!
- Drop redundant dev_err() messages after twl_i2c_write_u8().
  Thanks, Andreas!

Wanhui Fu (3):
  iio: adc: twl6030-gpadc: use devm_add_action_or_reset() to disable IRQ
  iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
  iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe

 drivers/iio/adc/twl6030-gpadc.c | 41 ++++++++++++---------------------
 1 file changed, 15 insertions(+), 26 deletions(-)

-- 
2.25.1

