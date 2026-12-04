Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376333;
	b=YBskJp9630SSdFBNrWKHxxLJJRx0HyUAj/o5PwhwEVhQ0VAFsTSsRFHEfMm/SW9+NngE
	 NOZ/rk/fg9fJyyvUlER5IGYd53eZ31k0b5puClwVZopcqORNWVFgxFNhV5NUJ/LCxas1z
	 mZPhNL92Q0n2pr27csSk7GJYsRURY6OIq9zL5pyGkbwyQCyY33Vrq38XtocemQkjB3eKz
	 gx0Usj+zkcxvpzcvTZsQUtpMHiA4fEVjT4MN0+Fb5vYM1AuxRJenKeCCOZp4tM+ELdI2n
	 sco8j0alHX1WzjktM+y1G8KN9kvcjCFRERxR9RgvOr4DXfrUkwEJsJVpxsSYyn/mT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=puybzI36FJmY+0qNtQpgjRt6bKk3ITcXQ6MSmV9lrHU=;
	b=b7NiLdUkIDH/JiYn5qFim6+mzrN5HBEAle3oRX7OlP3FpDqW1K5gi1OBieHUmWAygJkY
	 foJ1G2e/Ty5FQxlrRPSGrouefXDhY8QcASNNblw7lGIZdbpsJ8VT8YoKtEsokqqd8PCDL
	 /vO/Dzktj0X9/i3rZreo2xDt1GP9pk6x8hulUdWSlPXA37878e4RQGp1DKWO84E7bePPr
	 94fIrj+mtDI3H+EzfA57zdOmsOxVv8wGijHCEZnpBNlOVCKjSNHDou/CwgKr/xXSd+ZL9
	 g/SBCB7SDygQVNhQceqog9rJeEcGNYjFi1yslBCsVsNONyhuZWrI7Tp5w0ZoFfiI1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9jPIyo3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3387606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 09:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3387606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9jPIyo3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c71feeeaso882945eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 01:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376332; x=1796981132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puybzI36FJmY+0qNtQpgjRt6bKk3ITcXQ6MSmV9lrHU=;
        b=v9jPIyo3ryGINUR05uEgcnWQrp8VVpVqrHKhjqW6bg3L3H3lrnPFaQd2QtL6T2gR1d
         pFqWW/1YJbqiX0+eXjr9yznRPDiQ3k0V4dwffhCVJUzl4mtba1Ej1b8d40RPWuYQ3rQ1
         VpXEo299QUPcU5SDrtRgFQeOOeDxqRinY7Qbr8jv5rS3CX4VZ0glZpzUsr1pTvQBPLTB
         TOTokJZJIdZxAi/IPINf0b5Q15c/WBgP/5jKvMJBqp4gMAllzZiNYyL2lmcFHAVuy0Gx
         +mJSFMjwK73eTJhvoSi5Ne02uj3Z2r0J7LozlX9+ZC9k+bAFXzF4dQlZjkBds3YqxuGQ
         jIsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376332; x=1796981132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=puybzI36FJmY+0qNtQpgjRt6bKk3ITcXQ6MSmV9lrHU=;
        b=vWYBisne/omvvS/kxjm4J1iXBQnWvpkhwAqHsV6eHEmDkmgPSNxyJWa70js04yUd4Y
         AJ3t08QQxC14zIi66HWCGwvRPdZMyUtPQedk27cIX00aZ22QhwZNm+qEIzonZd9KrjkE
         xjYi/LWQNe9gCBdZKzw2ihc61lgyAzTwqMW51PX/WFstroS2qP9ZeN/cyNrIFeMQDqea
         mE55vzmBEGjhSS7ffy3oQsRNE8p+IDM1Eh/EvIBB+izWB0Iw7D0VDA/5TnUhky46mgBL
         BYVMCRQRnHx4gBr3a0tO8RasT1WrVwGnoPCuXoUh/wNu5NAYG2B5tBEaNe1FDlelKZDq
         pAdg==
X-Forwarded-Encrypted: i=1; AL+hErEoniF0nPFqfmkisUSikRgcLI4ivxsRH8s+9QLxVCLiQngu/zyKs+sZGL/Mfxa2BD+nfwzrDCv2buQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+brf5p2pnJNmj+Y07uHqqJ6YbMzZIs+CpRirxh2ejG/qwdro/x
	BKW4cOef3dbbA4jP1IKtKujoyLDoGMKpPMNc/9TDG8pkkTba1v4ahQgR
X-Gm-Gg: AZFdTZe1wHYB7nkLrvJPnvZfbL3ariBu4EyXM+81cpU330fRteNfElxYfW1q7JhRf5R
	Kx4pyZ8XQ7DDNcfB9QMYaqcP0cvK8PJgIhYjIvT4sMtPqLoUweaDrhip55vI2Biv76fXzQc0a6v
	X/fW1SFNNsCVt3Ha8oZV7uvZLzYuOwQmwYJFXmJ28KVKM1kmPVsB5xjYZsV2MDX4H4cMNbhfZ0H
	vk2zME5PT4Bd95AAs/BARpbpOSlCj47nwcwAsqilF2xSd8UMH2dtKZLPKX3C0gYLK9tUAvrZKf0
	3Np/BTBj2pa8oGIpohiVlMDkLMgjQLJum9LrjB/cwRygJesBwHfvQiWLIwmZL0Les68hCQzAVJN
	ZKcWSN6OcSp7wfGld0LHQ01oQrjEaAfpes3fepQErmF6Z+j4DNgB9c/fM4i7pSAAOdjsjFBGsDu
	ddjQvwzRiEXeZRjTzWe40T3IkpP0csXCTjwUSej1rz5TmEievRetC4NsB34h/dJQRXHIB0y7Szr
	CoBJCSOhYNQp+KSwbhs4px8qvGnT+EwOWgjvwhwnaOtCyUeUY97OK1PYuk5mPwNTyrBPuO00Z2l
	jMaxFKVhA+8GMgfUFAzK38aKmed+O9x+PYvqGcU8YEOgecV1aINLGSxOZnAhyEdVCFWVTY9vbkS
	xCUpv3tzVYQJDcNWZdh2bHHtjdECEDcA3pfSdqQxsMPZ69fyHeV2k4lAdh8mxiAZ6sBJRbN41oj
	j/D/8Y9jRGqFpfi4NlMFIsEOovm1cVhc9Ejjgzd0t0KA==
X-Received: by 2002:a05:693c:831a:b0:383:b90a:3535 with SMTP id 5a478bee46e88-387521b3227mr1473724eec.24.1796376331865;
        Fri, 04 Dec 2026 01:25:31 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm5874028eec.13.2026.12.04.01.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:25:31 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Andrea Merello <andrea.merello@iit.it>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: imu: bno055: Fix reset pin operation
Date: Fri,  4 Dec 2026 14:55:25 +0530
Message-ID: <20261204092525.690676-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204084844.141321-1-jh@henneberg-systemdesign.com>
References: <20261204084844.141321-1-jh@henneberg-systemdesign.com>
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

On Fri, Dec 04, 2026 at 09:48:43AM +0100, Jochen Henneberg wrote:
> The reset input is low-active and this is how the dt bindings example
> configures it. However, the driver code treats it as high-active
> because the gpio functions set the logical state not the physical
> state.
>
> Instead of using the gpio the driver now probes for a reset
> controller.

Thanks for the respin. The logic looks right to me now: reset-gpio
requests the line asserted, probe deasserts it after 5-10 ms, and
bno055_system_reset() asserts then deasserts. It applies to
iio/testing, and checkpatch --strict and a W=1 build are clean.

Some comments:

- The DT still describes the line as reset-gpios, so it now only works
  when CONFIG_RESET_GPIO is enabled (see my reply to your question on
  v1). Please say that in the commit message. It would also help to
  say why the driver switches to the reset API (Andy's request) rather
  than only flipping the values.

- Fixes: and stable. The reset-gpio driver only exists since v6.9
  (cee544a40e44), but the bno055 driver is in v6.1. If this goes to
  6.1 or 6.6 stable as is, the reset is silently lost there. One option
  is a 2-patch series: your v1 polarity fix with the Fixes: tag first,
  then the conversion to the reset API without it. Jonathan may prefer
  something else, though.

> +#include <linux/reset.h>
>  #include <linux/module.h>

Please keep the includes sorted: this goes after linux/regmap.h.

> +	else if (!priv->reset)
> +		dev_info(dev, "No reset controller, fallback to reset register\n");
> +	else
> +		dev_info(dev, "Using reset controller\n");

I'd drop these two messages (or make them dev_dbg()). The driver
already warns when there is no usable reset method at all, and
otherwise a successful probe shouldn't need to print anything.

Thanks,
Arnav
