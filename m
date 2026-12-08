Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692620;
	b=blA9Z9ckH43nLqr5eROi0z9KIVnPRqWaK/4rPUbFW8qpkUs3SPpsXNOlu/Kie/30ezG8
	 P/otvNLoT2INdwVf2zo6xnZTA7SEKZJEXc6f6eI1T6mWfkBkctZj5S1x9fG/LG1mtoi2M
	 6wd77RNFPQwptld+H12nerztkSskQ7MSEUELfLHuV6SN0ZHCDZlrZcgWukHCiz4F7ayuk
	 otJxVxr57AOWfQIdQg70xku7+xFEJS/ACnrMmBsL8a+u9ZwR2SuWHpVzBssOaWoXcfGBu
	 vuZ5k70upqlDZssaLzIH3LnCb03eRgycSGP+2fu6jR2xdIC6vCgeqH/7v5qXI2yy3nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692620;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=I+dtwOM89os+GSuJXMFOB9MOVoQ/21X3s0c5fCAuUCk=;
	b=HJYwJM1pkP4u8FAejXbwTe/01yEic02j0Zc4PQNxjUgu8z/Z0Oa1dU27Xym5Tp/zteBZ
	 BN1FGRIgGbOf0/mnjy8ntEUaABvf2fkt0LecQYOQuYb6afWHXONP6pVp+8QZx1ol7T7a4
	 O5zuwEGHt/bdhkyMqHX+URgBl+EHR8TypdA1QYxCRobCC2f2LMj7ampouVw6WCJOdBPoh
	 2VuDkIIDrOsIuIDmRgr4XcJLSXihzg1tgf7yFuxhzRvj7CYc8y1PDLQDdYEyB4eI+EtQU
	 amrLoBLtrTidkItGtGLgsToqECPY8nH+i7ISEKPixWD0FG12FaNh9RZDvQQxpwlaQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ifB69cCD;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96BE606A31D;
	Tue,  8 Dec 2026 01:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ifB69cCD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=I+
	dtwOM89os+GSuJXMFOB9MOVoQ/21X3s0c5fCAuUCk=; b=ifB69cCDWhBooGWlM6
	IyfI8BCQwBQWAygcU7uEUL+mZXUTSXUKrkzV0xRUtNagcvT6x/lqT/tOv0LSbT9j
	vHKAEdXqoI4txnqeYxxikuOOugO2ixpl4nuXpEJZgqWh/7P4a5uQGeconcOvIUKC
	u/1ZfHV0VR8SiEOGrOMvas8ms=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_3ZwWhdrqiiRMg--.46678S2;
	Tue, 08 Dec 2026 09:16:33 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4] iio: adc: ad7779: reject sampling frequencies below 1 kHz
Date: Tue,  8 Dec 2026 09:16:30 +0800
Message-ID: <20261208011630.330-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3_3ZwWhdrqiiRMg--.46678S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfCFy5Zw4fuw17XF1DWrg_yoW8Cryfpr
	Z0934DKr1kJFs0k3Z5AwsF9FyruanrC3429Fy8KFWUA3y5uF4Dtr48Wr1fGr13JrZ7KFs3
	trsxGrZ8GFyqvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRhF4ZUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RFTkWsXWnEkIAAA3t

ad7779_set_sampling_frequency() computes freq_khz = sampling_freq /
HZ_PER_KHZ and then divides AD7779_HIGHPOWER_DIV by freq_khz.  Only upper
bounds are validated; there is no lower bound.  Writing a
sampling_frequency between 0 and 999 to the attribute therefore makes
freq_khz 0 and the following division raises a divide error in the kernel:

  dec  = div / freq_khz;
  frac = div % freq_khz;

iio_write_channel_info() passes the parsed integer straight to
write_raw(), so writing the attribute can trigger this.  The driver
computes the divisor in whole kHz, so reject anything smaller than
1 kHz up front.

Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
Cc: stable@vger.kernel.org
Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v4:
- Write the lower bound as (1 * HZ_PER_KHZ); we compare values, not
  multipliers.  Suggested by Andy Shevchenko.
- Rephrase the trigger: IIO writable attributes are mode 0200, so drop the
  "unprivileged" wording.
- Give "the driver computes the divisor in whole kHz" as the reason for the
  1 kHz lower bound instead of claiming a hardware limit.
- Add Reviewed-by from Arnav Kapoor.

 drivers/iio/adc/ad7779.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/adc/ad7779.c b/drivers/iio/adc/ad7779.c
index 79fb38d..537c281 100644
--- a/drivers/iio/adc/ad7779.c
+++ b/drivers/iio/adc/ad7779.c
@@ -278,6 +278,10 @@ static int ad7779_set_sampling_frequency(struct ad7779_state *st,
 	if (sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ)
 		return -EINVAL;
 
+	/* freq_khz is a divisor below; it is zero for sampling_freq < 1 kHz */
+	if (sampling_freq < (1 * HZ_PER_KHZ))
+		return -EINVAL;
+
 	div = AD7779_HIGHPOWER_DIV;
 
 	freq_khz = sampling_freq / HZ_PER_KHZ;
-- 
2.53.0

