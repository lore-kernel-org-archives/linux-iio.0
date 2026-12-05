Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464414;
	b=Ce4/fTxAVvGxswJLJPYAgf/u11bGRKXyJ7poYh1FvN91MxZr24AvLPpiPd+1vuYS3kH4
	 UFbjnb7srlb2ELSZv9aLTN/oY6mEZxNe32NrT2HzVZ8FexTIZUMxIUJ7M1Q9CL6WBBEUI
	 sFs/ttEXbS9v5OMEa8ag7d7rK4KXkXn1Xuzv93d87b5YEbfJUqvWrCDtZ4lIiX1j4WXRl
	 nasWGJYZZuE/2QVISWq3Y6vO0qjT0gOK8HWjH2mo/GJNnfMaDIIM7nvyEED1D3Lygxhjd
	 4o6Z8oNxs2p9OKrMu45daevxvX2wJbeYfdp2A1Q7vcp+9N6z8FHOLrhDdRLaja8Butw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464414;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3eEe0Mc7TqNSTXk4GK/Z3bxjKWAFeQN671fWbI5HftU=;
	b=KAYCw/tnyuDdLsOKRVIigl1AhX7f5+90nb7pBj6bPIknrpW9NRC9pjC6Q6/iRgBi/deh
	 2oA0b4OUtf+v4Z8wKfKAcYHrhPk1qykRjMaGo8EfZabi77c891iBZqdwqyqPmnT9Efrx7
	 OD1MHE9pt7A1Ps39B99lAR06xCpLts0PREuQv3ckKpM0KrR7UcTffhdFhKssQHGIMsW00
	 axYfEKb6ug/+oqvxMnmZrO5kTJwbrA060ICpS70gXHgRkqx34maYFhcUmNFCxM+P23ZUW
	 qTsxv3rSp6s0M0/hELNggeiAFOPR1WNhelwdZHmS7wWrpkHwM2PpSGFqQ09ZF4uZeTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZXtCPJ2R;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395E0606A322;
	Sat,  5 Dec 2026 09:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZXtCPJ2R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3e
	Ee0Mc7TqNSTXk4GK/Z3bxjKWAFeQN671fWbI5HftU=; b=ZXtCPJ2RCJCnETwRqa
	TNbUZS/N1NBFjUhO0g2Yw6IlQYOQYECb/EuUM1/HU3tpAq0xYRKtLvgGh0LjXHbE
	7dgHJWY0MBatIUOoRWyIMDQv5/REMx8BOL6Y1i2qsxBlK03KnlNW9IVwqPwFuiJp
	2YfV6tu51uALBOr8pWJXEkM8A=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l8_13hNrgPwGNg--.10071S2;
	Sat, 05 Dec 2026 17:52:54 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Jonathan Cameron <jic23@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v3] iio: adc: ad7779: reject sampling frequencies below 1 kHz
Date: Sat,  5 Dec 2026 17:52:52 +0800
Message-ID: <20261205095252.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205010555.77-1-shxzhaosr@163.com>
References: <20261205010555.77-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3l8_13hNrgPwGNg--.10071S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfCFy5Zw4fuw17XF1DWrg_yoW8Aw4kp3
	90934DGr1kAFs0k3Z5Jw4q9FyruanrC342gFy0kayUA3y5uF4Dtr4UWr1fKr13JrZ7KFn3
	trsxGrZ8WFyvvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRW89tUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RaU0msT3vZMuwAA3a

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
HZ_PER_KHZ up front.

Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
Cc: stable@vger.kernel.org
Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
- Rephrase the trigger: IIO writable attributes are mode 0200, so drop the
  "unprivileged" wording.
- Give "the driver computes the divisor in whole kHz" as the reason for the
  1 kHz lower bound instead of claiming a hardware limit.
- Add Reviewed-by from Arnav Kapoor.
---
 drivers/iio/adc/ad7779.c | 4 ++++
 1 file changed, 4 insertions(+)
---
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
+	if (sampling_freq < HZ_PER_KHZ)
+		return -EINVAL;
+
 	div = AD7779_HIGHPOWER_DIV;
 
 	freq_khz = sampling_freq / HZ_PER_KHZ;
-- 
2.53.0

