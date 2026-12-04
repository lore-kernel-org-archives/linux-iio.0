Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401942;
	b=WQLqBeC+luVIjlqDbrgbji9OVph19phEd8klVPUFTGGMbJfBBkteW4UaUO8IBcnnxWbr
	 bRRxTkUst4AZe4+baE+0V35qtFLuSuIbR/WaQV4v5cziFwQ6Pv/FO/ZWjRfDsBhB+iCLR
	 hJ0crTi1Kvb+G7jqe+vxeIpLzyLI3pnDW5dJ9rVczsPjtDOMrSroqz2Kty+jE7zc6Xpp7
	 IlBSyJztDkM1MElosWX4/gvFLMBABggpwgZuMqIgjBXezFPrMh1niTvWA+t+JVIgBIdWr
	 LtcDkGpLUgC3gtwNb01dJn59JfvAErTbivXJ+0/nwPwQDwcDtN0WX06cNY97nTTlWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yZh/EnIUIo5OIDqTPxppPDuNrMPQrM4K5JG3fnIBT5M=;
	b=WYu5xg3CuyJJEP2pBcZNoo5q2OufhXT7X5vYdmIsFE/MhgPo1Te96DgVVXSX2TV6Bsi0
	 LuJQtt7RV/Sh2Mn3l4iJI3RwvsnGzYnkK9r5WGVN1SxHhglD3ZEduQ83Ftkk57t56/y7d
	 mdX4cOAalxEtO5BUtYpGs9kvetn9oOddP8QrlSj/p2o7433vs+qk4zFr6aHnIsOD6+lFc
	 UvMcyAW+TK79BAI2c433JBiNG2AwJJgTtM2JoEXj1Kw5VfRfNgXLfinDbhPDEpAsiBVZa
	 LeoFPBPGMRYCEa5MgdQ3fRqSvhoBfYF1DLvabgbcMqwrjr077oDJHtliG5i49wfeHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMps6r84;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27A0606A335
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27A0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMps6r84
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so1589734eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401941; x=1797006741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZh/EnIUIo5OIDqTPxppPDuNrMPQrM4K5JG3fnIBT5M=;
        b=nMps6r84GopVCItq2mGV/rLG1zv9N1Z/RChwGy1mD/2TcENdbdMJULUdmPt0N6Lm47
         wRPpLsuKSHcgSGzrz52rfKEWmsTTwcMAQsTtINqIIvVFF2jGHEAZOZkjaUanim5yd9I7
         abVQiuDNMhHCPbifwHKJuk4c/rZydK7nHga8d6aB8Ij9TB7GbU+o6vv4zYmunwNsZY3T
         kPeHC9t4qnwS6IPbrbns+tDJw6+JJ189D+DBT4vMwVCtXKusplIQO22SPuwIIwNZblI7
         8KZvtFnCNHd0VvLkXdBeXUOlW03oMVawxPCmgbzRt8I8+/QUbUHuzL4KZLbNfKgV55v6
         EH3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401941; x=1797006741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZh/EnIUIo5OIDqTPxppPDuNrMPQrM4K5JG3fnIBT5M=;
        b=x/rVs4ubp2eQH5Qy54lq0RsxJB3PfxLHH0FAmQH4GL4OGg9F+YeBWUL8ZRdsx4IeoN
         8DCOFUyN58vzy+zzETT5t25s99pgITn5wp9IKhlGs0vun9o2O14rxI8heL5ACUzUFzW3
         gp7TstDIED7RsdKcfBrqamyCSd6LxtYidDUAu8+kxybzZV14FMDZ+KFwyqeAUjt8gLvn
         39Jy9/jZ3X4CIsxWtm/EogpND4DpQF7E0VhII53COz+VZWN5lZKoJ4PYQT8mBEmnHiNo
         R/CYX46hg9RG+7zTAbiQ3DcgV7JkFvCA/0vPMP6cH9KdJipF8e7xUjVL17oig53nO9dz
         k/KQ==
X-Forwarded-Encrypted: i=1; AL+hErE9arurpSuTRzNLPWybQVWInQ+7uhamB4isvcNHN6pGMMTDpdFaGZD237sHlIUy350VCROcz3nEgSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj2ENxYpf3z/Tc+8g5ff/DFcA44qXUgy9kgnpWNoyBg7F66kiC
	ddumdvfg/Y2Vs87hl6cdI2vsupkYRrIZq02pRJUfIqeBxlc+R1e3FmhJ
X-Gm-Gg: AZFdTZe6uiaASmBlGZQBtTvvj6kFp0IoZwjiIs++4ABKGelIvyMC6xcr21kU3/Ux2Qt
	MuYOnnTIEQ/eTtg2VrWN2s1hviy+3IcJjsOanKGsf/dpudJCLjNgbNFYXHNMhtPhk3ZSbtkPDxP
	NZR5/WvHnwNk4Dvp/IpxvX36Hh+bKtC/GGI12IigFKQWsQDl6I1zz4tr4LbWy/r47pDloXDbQUO
	mbwDv/3xl0hE+WDWISz7Tcqb0nu6XgQm6J3J8jCYcAQbFe+o1ksulAORGrbFLwZ/5ODzK9FYiXB
	zi08Nk2bVy5a+3qLz5cuCvupNTNBRVD4TM2oTH7uQJg9MumNocRH01AKASc6fLePt3zsXflpnQe
	ha9oNiFzRo/ROvFOHkRFf70sGeSdH6estLdQr6WYevJQZXz0UHkxCeYxpJ7gf08dSGaQE4E/PbE
	OpeDTjRm+qnQwVyHYPInuSso4+zamoNnDVCuN/NbJGv+MDDounngDU650c7E0WGdS15oCyb88fW
	M3gApvoXVjSUUC3gk8UsxGjFMzN/j4uUvMorHsxRsp8zwe9g0FaEPJqrw4NJhhVvT1wE/LfOizD
	kMiRZTbByNCb3JRqvAlnQdlfZj2HqJOdE9426P0TGprJqfssAaFZZMwq8vndINWij5FJ8IdQAbR
	5QEcBj7cjoSflojZP/pecmiYSjzH6jiaafk9Iliokm5mnV7a91udQj3qjySw6FR93Yw/QSvRhnc
	5qmQM/qjj4nQoDa9arQoyd9gtwK2nHZ1rl+PZaaQW3xQ==
X-Received: by 2002:a05:7301:3f0a:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38752018ef9mr3343490eec.1.1796401940871;
        Fri, 04 Dec 2026 08:32:20 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:20 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 2/3] iio: proximity: sx9324: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:57 +0530
Message-ID: <20261204163201.924347-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204163201.924347-1-kapoorarnav43@gmail.com>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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

sx9324_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..b97fe1abde53 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -712,6 +712,10 @@ static int sx9324_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9324_write_thresh(data, chan, val);
-- 
2.53.0

