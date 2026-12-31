Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699956;
	b=QMz5AvS53ENtF5jSI//73vVXPQJaSAw1liSngtUjVAhUr9n8yCkcaDIXJeU1HSVnLxd7
	 zMsGLW3xs/1vzMVSX8hvN7HTni/rG8YjAUfBl5KGHexOY51p9JPUP1NIPyJMGG92u4GMe
	 hhjYqDic821RH0XKYjWzFEUvLr27Q9mdnxHY0VtpMAnDkz0nzYKp5eblFKSdvvp5bKODp
	 5BPlUSKfAA1TzlJ6MIZmLhF0ai7T1kbg4UggAaQWRVODzwt3GwWl5/DqmAudhg+uzI/AT
	 3kbzfP5fNHGwdqG0knde+o1SJhliPfKpobqEvmwwr492N5Uxf9V1us36qZ6hzdTzUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699956;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nWF5Vsub2sQtHg8P+SCivGRDsO9Vzu9gHKsHpVFFFoI=;
	b=fRhIPyxMthFrLR2eYIfFqHTloI1Ki3Pv5SOiZ7h2Q0nn79UJ2N0tiOcyaKV0x80joi0h
	 9u4HsBzZY3/HGsgvPsru5/GIFpXAbmSv5ANxzE8ie5Zs+d5KMYSQXU4FTusJaUZcLRtzl
	 Vwk5FdHKcd2LZcQlfPu+cDIitahd4x5ajNDUb5t8j+cZlRSk1FLM7aVJnZ2a/3EPwyDL1
	 2iFPmrVuByfP0vYlxApS27u+UVVOFBFdZt0zEhY/TuTthoKv0OL3rTnTE5feqEWF/82dL
	 H2AobCK4MA0uiTGWh3tc9MMhzTh5GsE2vTN6sB8AaOjj2sO6Z4ENYnQ4l5JtJZSEE4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mmIaafWN;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3D8606A683
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 06:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mmIaafWN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798699953; bh=nWF5Vsub2sQtHg8P+SCivGRDsO9Vzu9gHKsHpVFFFoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mmIaafWNqSxP8qFDFHFz425VoFgtXbUbee3hrHppInw855pC1q/XAu0h+hAJ2qPW7
	 zZuzlCeHpeQtqKVdXQKfs1ex7dLdnBzar+fwLo+XnkP1/bAJZwnNuGjOS3BjdeJkI1
	 kvKsu4q7Bd459ErQ6ogjIQ+4eMwFMrX6JGEElRks=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id D1E08C84; Thu, 31 Dec 2026 14:52:30 +0800
X-QQ-mid: xmsmtpt1798699951tkezf0myq
Message-ID: <tencent_9E2989C37194B8A62AB754723D1D2490F60A@qq.com>
X-QQ-XMAILINFO: MQAOa38Yz/8/4BzKKn5wX7DC95UiWbxHD8HsCYKiouXZYEslG+mhy7tlyNklAJ
	 NFvBRpHT2UyegC2vEMPbKk9XbK80VJiYOdTF7EHi7Y9Rp78Yt1HitMY++8hlh9EpcsZIEPVRyRp/
	 KG//VJ/v4nlE/g6XLDUdoWuS4Rvo/My+reWOSvJDwmSEP1ylL+PBfamrR2NX+vvmuFw8wZm+jpVk
	 G3zGjoRZsdmgOiA2dsaIHVFQQWRGQN0vb97TPoko1w5XnMWNuZFiiW63KcZVNa6TXEe2sRYOKik0
	 aMsSS2j6ZK4+x09f7KWgpT6acmtL7xpJ4uElgtB42BzVvNKFEkThXHFvz85ZrG3jf/8RDqu5Grvn
	 6HEHS6fg/BfCENd15mzTu+GWVV2A/8u6i+2Uo7LestbYTLmvanzkQoXpHz2jEJ9gjxAtuTdSFFqa
	 Fb9Ntog/x8bByH6tBBCwvx5H2bLE526hEUKw1FYIBwgS8vAZes+keFt8pKRd2L5QEsEbfpSXa8U9
	 Xk9QzNZLyLVxql+FfxX7y4hcvjxMpLa+PgXwanyiSaUC3LE12eiqrLgI06oN+BEG4whSmiF5cyki
	 ZFnpaPWHLUzqc9GfVCyTg/HXEfvr25Cfk4/X/LWAFeUbXQ/HuGwR78M0F7fE5Cv6b+EXViHa6xxa
	 aDOWy42jVkz6gCBUsObS2zhIO7WqkwQDo5J8wGNRRz35b1xdu5h4bKI59V231JsmwCrT3dIumzSi
	 NQMeLZUZ+sgKNCaM1SxuN6yv1G+B9LrjMX3kd80RwZm4YwgiSflgb2++w23uWYV4LvkPO04R7/Dm
	 xQD7kH9PA1QrR9fyWziAWVOVEYBmx2x2gYo7V8uFCgmLUE26M08XR+N03DY2wbN7fwjmJ90qbNpx
	 wxT1YLKrhoSjV/lhsm+gCuJQANyjFqh1sWXE1DWsUAJMTTB3YKjIjC3OAc790v+m9FfCejrB1SFr
	 bZ9riGQgey7EcAY5nNz0Zf47FC4VNGx65ZQnMXbw7r1tri7/4lSW9Q34qGK+8+bqEHF0uyCvpixg
	 wlGAdbdyqr6iH3CZoSOH/4augibXau67r6MgtqKpIztXmJ/u4iOEbes+O7rvXsukGMKb8bV8IXll
	 h2Ll8rzD2hjNdqexBdnz5IWl7HGg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH v3 2/2] iio: chemical: sgp40: fix whitespace in sgp40_calc_voc()
Date: Thu, 31 Dec 2026 14:52:32 +0800
X-OQ-MSGID: <20261231065232.10272-2-2653430692@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_A25B89482A4CCB0757D6812669B5D228DC06@qq.com>
References: <tencent_A25B89482A4CCB0757D6812669B5D228DC06@qq.com>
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
index 356ab207304e..c4bb4980243c 100644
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

