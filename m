Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725088;
	b=mzP6KDdRyvjZP4A+jzEiaV/yyJLeK4TXaOcqwk0fPiyJXAK0BC91r2tFaAshxtWYADvm
	 FYo1OB1DEb2ZWSNw74EtpeoDakUhkc9YPE1+zeIkbyDB38lvTrva2TkXIZb+D9V+EHKw3
	 kg8Ov4D4JK+vK/ss7IFv751w/06cAjG2R31Zh4IG5G5j9GUErTxnO//xGIhwpFbon9QLA
	 FR3+kIKH2DXSLlviPhTVceQccauYWMRW4jfwc4/Nkf+ubfoHAoVw0CzTbKciRrd5RDybF
	 ZU34OBVFIjfmeDNRXbca7iLPWExy23dR5LWACLk6YBFXk6Ujx5t5T3X0hFsM2Z0B+kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725088;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QN+gc5wYDhLs+TEm1fnFsJDVZzvzOOaNf8Rdue+lfHk=;
	b=NZjkR+sD1XUkabfJiSLrPR9rN6A0tZD8buZfvngrJwOgf9cdkFvUDtBEpQG1yu4ZvVe5
	 4A0r5M3uLt8VVlDtHoeqKg8qTojBYZJfHLn4rM4DlhhPKEC3/uXGnd4LCtPyB/KhfxkMp
	 /pSX+KEQcH3bcKr3UAFpfNo3h1QCvViTkyGKUMireCT7z6k/DPNKwx7gupDFBGyGGVCHj
	 sdzb/xV5zqhcIf2bUhaXPIYoNvCu/NFpSabeUxzch8uC1RsZPy/K69zxctc3ECmXG5xRx
	 xavD1z/O5FTXiHlTjKnkJI0HjkyTLbpz/sWsm1+10r/fsA7u45KrAN7h+mGQmMJiL7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=drx5eChD;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FB2606A31D;
	Tue,  8 Dec 2026 10:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=drx5eChD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QN
	+gc5wYDhLs+TEm1fnFsJDVZzvzOOaNf8Rdue+lfHk=; b=drx5eChDHB5S5f3rZl
	1zNCDQ2NyaAeV0Cbzawa+yq9A+gEEKkoJ++GevmU3qzSOveDFNd+Rn/h+6ipc76d
	N4yhWYyUKknkoyjqcoA618ziMwxaMipiECyCNKJKTLd6MknlYarzGIHfMqkXVuyA
	694CawCddGN5aEY2VnyQo16WQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_6892RdrkMkGMw--.3797S2;
	Tue, 08 Dec 2026 18:17:35 +0800 (CST)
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
Subject: [PATCH v5] iio: adc: ad7779: reject sampling frequencies below 1 kHz
Date: Tue,  8 Dec 2026 18:17:31 +0800
Message-ID: <20261208101732.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3_6892RdrkMkGMw--.3797S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfCFy5Zw4ftryUtFW8Zwb_yoW8ZF1fpr
	Z8Ga4DtryktFn0k3WkJr4kua4rCanrAw429Fy0yayUAw45uFs8tryYgrySgr13GrZ7KFs3
	Jrs8GrZ8WFyq9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR1GQ3UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7h8mZGsX2T+8WgAA3P

ad7779_set_sampling_frequency() computes freq_khz = sampling_freq /
HZ_PER_KHZ and then divides AD7779_HIGHPOWER_DIV by freq_khz.  Only the
upper bound is validated, so writing a sampling_frequency between 0 and
999 to the attribute makes freq_khz 0 and the following divisions raise a
divide error in the kernel:

  dec  = div / freq_khz;
  frac = div % freq_khz;

iio_write_channel_info() passes the parsed integer straight to
write_raw(), so writing the attribute can trigger this.  The driver
computes the divisor in whole kHz, so a frequency below 1 kHz is out of
range.

Fold the new lower bound into the existing upper-bound check and report
both with -ERANGE.

Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
Cc: stable@vger.kernel.org
Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v5:
- Fold the lower bound into the existing upper-bound check and return
  -ERANGE, as suggested by Andy Shevchenko.
- Write the lower bound as (1 * HZ_PER_KHZ); we compare values, not
  multipliers.
- Rephrase the trigger: IIO writable attributes are mode 0200, so drop the
  "unprivileged" wording.
- Add Reviewed-by from Arnav Kapoor.

 drivers/iio/adc/ad7779.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad7779.c b/drivers/iio/adc/ad7779.c
index 79fb38d..13790ba 100644
--- a/drivers/iio/adc/ad7779.c
+++ b/drivers/iio/adc/ad7779.c
@@ -275,8 +275,13 @@ static int ad7779_set_sampling_frequency(struct ad7779_state *st,
 	    sampling_freq > AD7779_SINC5_MAXFREQ)
 		return -EINVAL;
 
-	if (sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ)
-		return -EINVAL;
+	/*
+	 * freq_khz below is a divisor, so the frequency has to be at least
+	 * 1 kHz to produce a non-zero divisor.
+	 */
+	if (sampling_freq < (1 * HZ_PER_KHZ) ||
+	    sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ)
+		return -ERANGE;
 
 	div = AD7779_HIGHPOWER_DIV;
 
-- 
2.53.0

