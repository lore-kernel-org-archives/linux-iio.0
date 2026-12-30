Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626256;
	b=c9Ym/b8RiasEfWbqDNxFGTgjTAFtn1cmJt42ckDBuhgWOawVuvEaE8PawemEQpuZBnhP
	 c57gKts/zmBfjV0tBq1PKh1FQopqM6k/BL4i+p+WfkNp3BKklVnbZNU8FTreofHtfvD5e
	 /JISwr9lH57Yncmz4MDhyc4H2Nb+TM24haG0O9URBAANL0HIIqEKaxP/1pVzA6H5j/lUr
	 S/D15p05vtDIr4ImemHmgIXc4W85gb/bVPtWVI11kYHQi49IKRAWFFWooDcV10r4jk7Bx
	 6HaKq1fTNjoW930BBoDPb4tmIcMRu9noAmEROH/hcoZG5QXeLej+x1+D2la+bsxyENw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626256;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WYOneXgzgM9kMXDYeAZ9CnL/xfonET/Qi1NnqNMOKO4=;
	b=Uq2wBwOKOeIolA47Folfo1C4/rewvAEIYKC553LTmmQ6LWqJNHgz2V2EKqSAyD9cFZz5
	 4FTJY7pr6wLN8ZHdRmga41G1em3wK3T8V+9Gx9bIPkLJ7xQJ1N/FTY1HMNmG74diWTKlZ
	 Bgj10kqi5RE9MMm9Rv9O4St2I6drCtBVk6IM8I7DCxHN8Vi9VgfrkWqJW1anKttic+Xw/
	 yakb7luwr/J+qq2C2f+pyrLqqIvvL9xGA0f0tznFMIeTMerakOSyY46bSRtxubbIdW1i2
	 AUdycEvY6iHImr06iLQLXr+phJQbgJpIz/6ymPgR8e7ttAe+m5Ng2tno3f6Y4WeCd6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CMBnpsZj;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18CB606A68A
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 10:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18CB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CMBnpsZj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798626248; bh=WYOneXgzgM9kMXDYeAZ9CnL/xfonET/Qi1NnqNMOKO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CMBnpsZjP0e9NNJXyI5SjAwYV5rhQDjHo32oEzt4HEG0hEL0ULfs7h5VgSETVEpgf
	 d4Ls0F8TvYhFyu5YwmLr36dA9iB3legeIJiZmLOt1zlZl/dy5TKEynw7/+fXIxqSwj
	 Py/dfuexqTSUSHjZPpqiSNRRl0f9NAJ2uk/BlbqI=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 60291884; Wed, 30 Dec 2026 18:24:02 +0800
X-QQ-mid: xmsmtpt1798626246tm5b94rko
Message-ID: <tencent_C87EB9EA0EE848199596E11E4A9E52515A09@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GurDNkokKSCq2JLWy/s+OlSIfSfw/f2jIs4h1VXNO1H1nl1qRu0
	 s/DQa9oYtxFe1kmgcPhpMnx6skYzhaTHzntzMdC55M0/aidZcxrHM5QmFOUL9uxJypGbjj9/6fus
	 fks4juruWT6Yzag5Gd2os62BXbA5DV78LxCZ1nEzvVNz1+BF7lta89zxsJGLBn4DbsgzYih1Btu7
	 vcRJfY1R9dWLtN1dScaKGzARJoHmPl3tA43knuFdCtgMrq3yKOV4+XJldu3BJeoyNff5j7GWe0+a
	 5MTfLyNqQqjndmj81SHL3SkFE9i5JdvAk4/vRgjT46AoXjK1VvKnCni7CkrslmYS0pWPsND8sY4b
	 BpYLbzAAE/zB/q50uon/FKPwZQna6bQZvIp/ftsmQiwkkwlywedEs+NvufwLNykh8buq5QEa6d41
	 gEWGmaeL9E5meRkl+oWGbJd5w7DwBr0YGzTl79Y0tF2OGDlh61eAZcAkJsdfEa3qaqkVbwni97r5
	 8wrEr9YEBhvYB1hnXEAzcEwJWbJwroNdGg3cAm+3bsiTm4UgODGAQYmlsHmW6QKGC1iizh+BB/Ni
	 7CYhKiGoHEXvElnnhVtPkn58kkoylpmyrpKgihsdM/kZmuqKc483COmb6MY1CZWP8l/lrsX2S1Mo
	 /Dc9qMPWd5zH0UfVK0D0y6YLU/YMqpqWke5wdiJFnp35pgY4LM71ld4zcSTEiyI0SaWb7Zf24hpX
	 g2Ny1FiVqZ0CQ/FtDhRuRtbcnJ4bEQAp38UwWOH+uckRfM2or+QpxZC88aNVYGlAnpRITMVXjVeD
	 MEFglcniEp6xPbTwp+jBQjx5L1Ia/SOavGR7T5z6EmHsggNl1pinad5dlAX0skV+EXlKwwu2fArj
	 TZFwbpU0LXZNMYUa/qZwX6pB6fzSskAjU4dF90CaA9XLLeKmGiTXqQxn+AAO1ejgUZhu/AyWGWF6
	 SpZMoYd2tOtsuaUntdBkL8OULooyXj9nGWNjHUmuU/gWz61qck11fZLpWJjSjPQfmuMFnUQkAG2x
	 XXpK4KSxseSHAlgOUMrnlvVDA5pRxjM/INS5QIUTlipC31TYdqBW9jSlLOIHDQhwYbo5t2reMQbN
	 SVHPme5JB12XwdrADSQAvtHCoaoYFgoQhzVotX
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH v2 3/3] iio: chemical: sgp40: fix whitespace in sgp40_calc_voc()
Date: Wed, 30 Dec 2026 18:24:02 +0800
X-OQ-MSGID: <20261230102402.147121-4-2653430692@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230102402.147121-1-2653430692@qq.com>
References: <20261230102402.147121-1-2653430692@qq.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove a superfluous space before the closing parenthesis as
reported by checkpatch.pl.

No functional change.

Signed-off-by: Congqiang Gao <2653430692@qq.com>
---
 drivers/iio/chemical/sgp40.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index 9c50196c96ff..d2b7f962301b 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -179,7 +179,7 @@ static int sgp40_measure_resistance_raw(struct sgp40_data *data, u16 *resistance
 	tg.rht_ticks = cpu_to_be16(ticks16);
 	tg.rht_crc = crc8(sgp40_crc8_table, (u8 *)&tg.rht_ticks, 2, SGP40_CRC8_INIT);
 
-	ticks = ((data->temp + 45000) / 10 ) * 65535 / 17500;
+	ticks = ((data->temp + 45000) / 10) * 65535 / 17500;
 	ticks16 = (u16)clamp(ticks, 0u, 65535u); /* clamp between -45 .. +130 °C */
 	tg.temp_ticks = cpu_to_be16(ticks16);
 	tg.temp_crc = crc8(sgp40_crc8_table, (u8 *)&tg.temp_ticks, 2, SGP40_CRC8_INIT);
-- 
2.34.1

