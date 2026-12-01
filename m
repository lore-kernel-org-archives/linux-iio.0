Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098179;
	b=yaPaRD1kTcamvDCdGgZZzBppBu1jfecjlKnvW6SemJEc91Vc6aFah1WNZgSAtTyRtJ+t
	 gUzJrDTNnW3JBSc2AfH3YekA+ZN0Agg+GWVXbZXTLDvjMZHw5ZjHuEL9p0+Bi5dqKHMW5
	 EJc4jHH+uVNCJEP1Hom599Odq7IHhdoNtRy9VEpbKk+gd8ZDAm2898L1trU3lUs+fw25/
	 Rs25UWto5L+tEXvZC51RSTPUjokIDd/WjesvUKHXN4maymS2A7uAyM4L41ZapS/WRbIui
	 2wQ9/vuUDdAP6qYv/qXWgxFdBqG2jEv6vs5nCvaAEt/+lCFD78xCQMlEOLRYtlmct9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098179;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=dCBc+sSwr7EAHm3yzGkc+wRbSoWXPu2sVXaUls0808E=;
	b=zeo0d/Dt72ZvDufOQd12mb/A8tox5wzDuZQCEbH0KUfoYx9zJ9IXencuCWrUHAd9WPBV
	 0EpZ6wehtzMfCiD3YqsDg4bfsJLfzKj2JX6mpQ+C2w5M8RHB34IRkhPwSoz6y7dPf4tQ5
	 zmXkZ2D8msU9oHbH8JhK3O3C34mOFQxDil+QUhMwreae0QrT3df4wBtYEcGZ9wCGerXFs
	 PQZTY3gfqcyMLJKBCiLrSD6xsrMfkYMA9ECFDEJzo7WF4pkArE0++T69nsnek46rMaeRu
	 cGu6dMjFk5/1nPYok/s4UoBkz8ZbueyFOdXWDAl3l3Eq0HCX3+d9T6613LyJGyp5GBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kGDOfExe;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8DD606A31A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 04:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kGDOfExe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dC
	Bc+sSwr7EAHm3yzGkc+wRbSoWXPu2sVXaUls0808E=; b=kGDOfExeb1aj6Ke03X
	Eg35pWC4d/A60M/7zidEtMoZwa3j72siLxOA8PpvZ5/a+8JTcaUlkIGySYSShF0R
	ojbSnQWO0fGVV+uWm8Htc0Hc+oLnn0sYuJ9CAR9ky2QdulVE7Ij64sPl6mEAR9Ir
	0ODGXC5wf7Ut78jiD/Gchyhaw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3n6xaSA5rCxLjJA--.61570S2;
	Tue, 01 Dec 2026 12:09:00 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	kees+treewide@kernel.org,
	o-takashi@sakamocchi.jp,
	bhelgaas@google.com,
	u.kleine-koenig@baylibre.com,
	giorgitchankvetadze1997@gmail.com,
	crofts@kernel.org
Cc: linux-iio@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v4 0/3] iio: adc: twl6030-gpadc: convert probe/remove cleanup to devm
Date: Tue,  1 Dec 2026 12:08:18 +0800
Message-Id: <20261201040821.3003891-1-fuwh1120@163.com>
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
X-CM-TRANSID:PygvCgD3n6xaSA5rCxLjJA--.61570S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy5Wr4DKFWkJrWkCFWfZrb_yoW8Gw48pF
	Z3J3ZxC3yDtr4aga1ayF4UAFyF9Fn3CFWjqr47Ww1Sq3W7Cry0qFy8tF4xCFyUtFy8Cwnr
	JFW5XF18uF47CaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1OJOUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RyHJ2sOSFxTwwAA3w

This series converts twl6030-gpadc's probe error
handling and remove path to devm cleanup, and
deletes redundant dev_err() messages in probe.

- Patch 1 registers twl6030_gpadc_disable_irq()
  with devm_add_action_or_reset(), using a mask
  stored in the private data.
- Patch 2 converts to devm_iio_device_register()
  and devm_mutex_init().
- Patch 3 deletes redundant dev_err() messages in probe.

Compile-tested only.

Changes in v4:
- Store the IRQ mask in struct twl6030_gpadc_data.
  Thanks, Andy!
- Use devm_mutex_init() and check its return value.
  Thanks, Joshua!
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

 drivers/iio/adc/twl6030-gpadc.c | 51 +++++++++++++++------------------
 1 file changed, 23 insertions(+), 28 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1

