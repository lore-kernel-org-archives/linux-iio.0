Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546852;
	b=waxo6F1XKYVm72Wz+s6yz5t6lQdSPOaReP3OHQYQE9j78D4y0P6Dijb0J2jJHxVpuEff
	 HwGv0uAl1dfnmOE1Ar8+EF0rLk1ScwpjguqV/KI3TBGmG1tYENcfAVGTkY/0Z+zTXOiB6
	 k2H+5Pp5KfYvImb79vDbhh9uWIVQpJssbtDN2O0E8wIPP/+F4VsLd++nEhIBheflpyclx
	 WIwawgeWX/1w1d8q7Hu9wwGb+Ak5WJlamk+LPaiYaIF0Sk2gslrlvKulhFR/n9k65Tebq
	 KND6yF/gQbvhTBJNV2UpJiyLAGr9tuYgRM0El2GreEoGWVMVswnpIwceaXSH/HAFw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
	b=pLsrde4PRUbulzvI9V68qN+HU5BRgZkQIlnoJVcRTQCGDMRh9X0Ke+aGI0+w+oZs7n1U
	 u5sTvrKLdfwsStf9LofbhNK87lmzyT5O2KL/B2DpQrJ7xLYSumE89T+BtJMByqdEhbF/W
	 Gu+ZL/lPmD3O5m8XcmStedXcGkocM960DVo0SA4zOtBdFvj0F4FbQNTf5BbzCAWh73soy
	 +62ZHmhq9g5uh+BkDYCUEodIL5LdbQGuHTdwPftQqhNArykoJJcRNJJHKYguqIDIsCYVt
	 +CGN4u+YciWIOOi6coaml+R3K2nqgrKhpuB5vYYmSWAhdywjLN9EE+WLfluPTEDMlMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="cEg/YwkG";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FA6606A69F
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FA6606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cEg/YwkG
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so191156266b.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546850; x=1798151650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=cEg/YwkGa9jn9BkHZYVB4wWKSs6eYIW69cOevItbH1UI66GYyP7zLuI0vc3bLyFi7X
         +m0qfJ09rMWM5LWzxQ+bSZdcwooRno6DgQnVlNbee7cTiZ40uCgC8y1DxNPxla0smPEc
         k/cUj8IIxViTuODnAux6p8/J2RgGmlamXuQKlo3VbIGhnkzBP0rMNTrTVQAyUkL6l8yL
         bm/J2zHDIb/3dQ3s7pUiKCV8PgSnwt99avyz6y7mfIbwRnsp35E4tTqgZ93sFAmtD2Nu
         QbS6wuxW2O/mPnIqoMmEjkWOYU+Y5U93Ysav4AqUnUTRLBoIl/WBQpblq1lRtzD9k+eB
         cltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546850; x=1798151650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=YCXPFGzJT1vEd+ZAZkj1Yg4WpZFA/KizqS2b3LCmG0rD8WFWLrw25GAiI4HhNL0zJW
         kbONUTIgnoaFpz5xJ/rzLa+DB0fOy1fWWSIKLx7hn6TVxFU5kja5/GtPmew7/al+s+Cs
         dcAQYFDczcHS8ZgtHY2nUK+98mQE1v+SH30HMAMPeYFmbnt3EsgiPK+u1xHiX9FTt/Zm
         xNoPBiu0OT7aVwlkj5NKW6I02oQKyGZKdCnuYdsYY7BIzBxzYAUArwlne37jLcbsQ2Xk
         hGetrLi5LdUxZLDiksxxvdLd88NAQ6IB2iBYq4AfTj+YGH+mgh4as0M0alHzUegXChfO
         ZhIQ==
X-Forwarded-Encrypted: i=1; AL+hErGm9td8oNtBXa+jhHEY6JgjZ1+o6mObQnUSCxCu/XXXikxLQ7+cRl9YwkEFukbAWxA88+2gOkOe3Vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSsTnCBbd4B7AKqTFPpeRNL2SpegFJL4b26JyzU5Vco7KjSuHq
	wIKhGbK3srpgsIbejPMaaJWI5j4udxPOaBIhL/ZG8uBTq7Un+xPvL5wMgICkg0rnGQ8=
X-Gm-Gg: AZFdTZc76yX4S6kqY5tFhhe6xN49go9tpxqvi6KW2qelOnmMFDXsIUjgpE7dQBOUDmx
	o0oohjLnv2v+Ekzwfx8E+ZtXMPVd9eXa/mLkQJgbedCUGy/7sbotmGH8O6y9dD5Ogcb2U9JKnsu
	c1WdxfWM8Sg3ucEEZ+7t1q6ipZaWY4Nim8qL00d0Vtlm0SaQED86RvKo2YW1Grrm7+X7M858aUl
	WGpsjiKGmavz19Q+dmonA+K9XLOykb6W1Ak+MuJKI11UUnN46JsjctS77lFYYccxv2uyBxGoPWQ
	TotZqMQIMHfDU7u+24I7M6dPkg1abywoycbSCYN/iEJE7/tLE63pkdMt/MaS+3tFInqPHU5M+eb
	lZuOedouD/QWBq0YpoPOzkm+KlS55wYIr0lEt6daW5AT0Cc61OFKhzvHg/yA5zQjuXkkJRgysqq
	xbgK/CqVGUCEN8oTRrKxHBxnNtawBpVCOc9v1ffv/WP7xEj0eEQgyDQp3fhH1be4/Z3OPtrYSbf
	fALeR9+Oo6xtd3T6bX9lqf5AuYAaUED2sAJmIJ+P5j+8QuyFdZCmX0gV8rzWTBNghtCz+KJpVc2
	csKW/UcB1VD3z5F6/CrPvsHEl5qUIIMx+HsSXVSDR2M6F9BJLKSuasMTChiiu/kxETQD3EeGXKY
	KzS0PfQPovQ9UoW6aU63ySZIK7THRZeLrt3adBIY=
X-Received: by 2002:a17:906:4796:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56bf84189dmr12718866b.15.1797546849684;
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:05 +0000
Subject: [PATCH v2 04/18] mfd: sec: Add compatibles to s2mpg1x meter cells
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-4-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver cannot
find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.98.0.rc1.299.g237ac43ce3-goog

