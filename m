Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432801;
	b=HkKPWPDP25sOKM2BptzbgTnPl9uJIl29GPXI1VyuxH1/CE4duvMoRTVrKz2b9+zNf3XT
	 2eB9o2yHYWa1H/c4gumgjOs8l3O4ipqIQJ6diosjPfEQInFLK9vhMm0SV7mvdJoANysFh
	 Jgsz3b/3AE2Isvgq74kTH8ehlEl1sgA+r+2ExWEYYErUxfVWBFtyhOalhjCEDC+S3hDA3
	 2u/Uy7+lTk1w5/7Z8WmTpm+OJpID0BDm42h7lH/i1KLhWBARbWC8bFOAQpAILkesLvoyi
	 N40+lwdt1bn2bjw4BsOloMCAJdrcRUhqlBX0RA51kqzRtH8ZPXioIm32BOfHv/47JIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432801;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5G382FlJamtM2WP3MmjkIlzsP/SweZf2So/mws67CPg=;
	b=EUCgh5MlEpda+/NtGLTt9XYfEaDo0ILkv/45T+fc61E/YHNjFPvallTgtepkCNdHLU1B
	 IqUQEDw25zUg2YFk0/kMJgUfzfSEF2SzZO5iCP5hPGIp7y3tqHB7jfx5UUTMbtjZPsEEz
	 wO2BEr5ozXlFyhrFW783ZLmMPbw8wzzcun2Q9oe5Yo3RVAKqYYDdYPAiwPGhFAXIm9xkH
	 aJpL5rUJ7QwGvjweCOT7jWQS9UCQWb7Gnt/cIqQQYQkLa6ARTylxjbg6pT8krajdzUvYm
	 wY6S/WQv4gGFG/ESaC58ttwueUMnZ7bZ1MrEU1uKnIMu1o+StiId/HI7FD90NDUmkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="hl/OKlIV";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80378606A322;
	Sat,  5 Dec 2026 01:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80378606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hl/OKlIV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5G
	382FlJamtM2WP3MmjkIlzsP/SweZf2So/mws67CPg=; b=hl/OKlIV7uow7x/fSG
	r2M42zcJbckCLweWUA6Iz4C+H7TIjZjyLnroshfdC/A3OiqAY138ph2JWxXAApNj
	y/LNRIyDbewFo3WMwVhy6nQNwL+lrZNCk6et4r9Tpww+IlRa1sjkIR16mUiHK3Qq
	QDyFFah5UvkJKQxVsECr08yS0=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDHzJVzYxNryUa5Lg--.59898S2;
	Sat, 05 Dec 2026 09:05:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Jonathan Cameron <jic23@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] iio: adc: ad7779: reject sampling frequencies below 1 kHz
Date: Sat,  5 Dec 2026 09:05:55 +0800
Message-ID: <20261205010555.77-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDHzJVzYxNryUa5Lg--.59898S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfCFy5Zw4fuw17XF1DWrg_yoW8Gw1fpr
	Z09anrGrykAFs0k3Z5Jw4v9FyruanFkry2gFy8KayUAw45uFn0yr4UWr1fGr13JrZ7Krs3
	tr9xGrW5Wryv9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRhF4ZUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hWV02sTY3UrzAAA30

ad7779_set_sampling_frequency() computes freq_khz = sampling_freq /
HZ_PER_KHZ and then divides AD7779_HIGHPOWER_DIV by freq_khz.  Only upper
bounds are validated; there is no lower bound.  Writing a
sampling_frequency between 0 and 999 to the IIO sysfs attribute therefore
makes freq_khz 0 and the following division raises a divide error in the
kernel:

  dec  = div / freq_khz;
  frac = div % freq_khz;

iio_write_channel_info() passes the parsed integer straight to
write_raw(), so an unprivileged writer of the attribute can trigger this.
The hardware cannot sample below 1 kHz anyway, so reject anything smaller
than HZ_PER_KHZ up front.

Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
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

