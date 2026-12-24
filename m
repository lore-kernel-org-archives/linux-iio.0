Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798125839;
	b=ecfzsOGVY9GSypEIPuVO3V2OUQXwWAebaXz2dA4E3mV+0J8xhXDmu27/NaMnYCkfK8Ea
	 pNAVOGYN/X0DQ/h/URFt7pBUaq5iUmSZY6RomSUqZ/C+VOC3LZSc6+KsfC4v/+PBJpysN
	 QxDfVglTrsQg7mf3dDX0HcQ14icDFaleKJekrnBegdbzF1kddSmxUiPFdaimOFEV89eSi
	 FjDOS1Zpd6e9SDkUxP/AiUol+jzMPApt2ywS8oX4sJxA4l+fvZJZxFAfYipMf04sGp/+y
	 xF/R+Z2QsJIIPrLCvPtOxnqIIq/+XBHZR/srQqFPykmcw/p/59AM+eLb5kLju3FD+ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125839;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=0cQo74oB5c+ZxoIbMfjU/YWFvZL5fV7mz5Y5EMSgQ4c=;
	b=f2QNnS98YWkXpd6SqdEbb4qSQqpXOyKlP4B4nLjht7CXg/ATKqzCDTzzZw92ditrOep5
	 xRiQt2LoyuCF7oPAFf/PdHavXo7gF8HdEcFIvCp+5v68FELRv/b6yxZs78Zko+ecfRGVy
	 kp5yz85+rR2vAHPqAuhMlz0D/YSOcolI1h9+KJPOQCUa9bj9ccZwPxvzMQcgP3dOKH/DZ
	 Cp9p+NVKEjhZHjTi++NYowF0jRQu0lylGzk71rY6Cz/5nJZ5GS6H96qDsRIc/CJctAsMj
	 ddtsqKljbx9o97YhKRAQ+816mhWHV5fxVRNumreKuYwkUwxrG6ut7AXfoXjUzPtQYXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=DhGq+oYF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12CA606A31A;
	Thu, 24 Dec 2026 15:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=DhGq+oYF
ARC-Seal: i=1; a=rsa-sha256; t=1798125812; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=Ro0ZuLRy/GxgYRprQ/qn+G8kD1dIiY/uqUqHYw0iuDr9Q4Aey1FZd1bAnySfqRLDGRZ/xtWZ0qD45w6uTKCSQrvAelyTyxEckjMmbv+8gPBMB5x3vutqenZK23bakydU3/M1DDNjzbt+8NTLl0758AtzCIhz1+/qai0RXj+kzQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798125812; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=0cQo74oB5c+ZxoIbMfjU/YWFvZL5fV7mz5Y5EMSgQ4c=; 
	b=BsgTPZtro035muUyJ9xxgcX3Q06OSZFabKNEkPtT7VVE/TvHmN0X0hNiI+SDQAbgQTCmP/pqQCZzDefRIRwatgm0e0m96o4nfIR2qwy07eaz1BSTD37P7vxQoHMS0MOwR62CSMAYWivW7z7GcWWg9RG1eGPtt1V6SNlOVMn47lc=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=DhGq+oYFLdhXgkK1peta0JkVoeBcn0a1/kTaGRo90/OSWbpWQ/AEUybmGDbXAOsCJ8hpq7/zRjKrYDePCwqmd2Hn+4+qALtW+J8sV73q+sKhnjQj5cvk3rzqGdY/APPw37tTA3rq8GUZVpPdIajzCvP5sEj18VzAhUHRa0CSqAw=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=0cQo74oB5c+ZxoIbMfjU/YWFvZL5fV7mz5Y5EMSgQ4c=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1798125811470805.6024204301523; Thu, 24 Dec 2026 16:23:31 +0100 (CET)
Date: Thu, 24 Dec 2026 16:23:31 +0100
From: Luciano Nery <luciano@lucianonery.dev>
To: "Vidhu Sarwal" <vidhu.linux@gmail.com>
Cc: "ariana.lazar" <ariana.lazar@microchip.com>, "jic23" <jic23@kernel.org>,
	"dlechner" <dlechner@baylibre.com>, "nuno.sa" <nuno.sa@analog.com>,
	"andy" <andy@kernel.org>, "linux-iio" <linux-iio@vger.kernel.org>,
	"linux-kernel" <linux-kernel@vger.kernel.org>,
	"stable" <stable@vger.kernel.org>
Message-ID: <1a2a8a67701.7bf7fd98198162.1832102079193701286@lucianonery.dev>
In-Reply-To: <CAFqz8L+RjSX32Qa2wGVqmBAiuSv8MG8Y1APD_1KSTKQWOE+xQA@mail.gmail.com>
References: <20261224102630.1988169-1-luciano@lucianonery.dev> <CAFqz8L+RjSX32Qa2wGVqmBAiuSv8MG8Y1APD_1KSTKQWOE+xQA@mail.gmail.com>
Subject: Re: [PATCH] iio: dac: mcp47feb02: fix powerdown state read back at
 probe
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

hi Vidhu,

> Can this also happen on a first probe, if a power down state was stored
> to the EEPROM?

yes, store_eeprom also saves the power-down register, and the datasheet
(DS20005375A, section 4.1.1) says that the nonvolatile configuration bits
are latched into the volatile ones at power-on. probe then reads 1 for a
channel stored with 1 kOhm to ground, and without the patch it reports
powerdown as 0.

i only tested the rebind case, with i2c-stub, so this is from reading the
code and the datasheet. The fix is the same for both cases. i can add this
to the commit message if a v2 is needed.

thanks for looking at it,
Luciano


