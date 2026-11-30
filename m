Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050861;
	b=g1egC7DczmAgCLcLCrTo7QP1pO+HvVfJIjVErWl8oc8CLfYYkJec0b7bEKuLfSzkCsls
	 FBdJQoLWlr9WjOK4uGlWovIQoPOazv2QzVmyX3jmLkAXT4m2Y7e0Aup8J+JlpAJiUgOjv
	 yVcN89JSmkTm7FnmA14fkbiqY7MSPN+eGbWimmVzKQcndTWzN5T9uYNvghFZECtsjXABb
	 YlRmXZZ7bISHtUqyEwTkdjIjO4oRSXflddWhCXtQOUqHmdy9J3FeJ49zbhXuvUf3NuthE
	 yY/HS8kOwWPyMeveASRGfMgCJbYvUauVVuL/ruR9qWPnyJCyNsKu50NtdECscS+LeiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e0SYrjra16YSSmcn2guaYdtbk6/yWbUZa/pCPpeG97M=;
	b=xN+/jdYJ+i07VYOm73CPhE9Fd5ieEuGi8qSFyv9FpRsvhWo+wTFSW81ww61SnxxBRGJb
	 UZVyrvbk4JTChPilPL089aN5u7AQjW0BamyfqjvoGeNMVTSpAYm0yGg/5k9w22lih/6+U
	 4pFlq1l/ZqcW/MY2wPEYl9Q9tLN+AvHYDc/3HQPs4diRDhwObszb6rQ9qbLGaWJFC4zbl
	 sLjB0XvYGaBwujMqDv6mOqPVStFHFZ0LiIj6l0zv38Iz3/xKZAJUUtiSdM302I01afNrn
	 B1xhV8s2NbtmxXfOVvK3Pf5649bDP6ZqkHFNeXBTykNjft/mjS09xLqn+47XieyOfmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsVmjIPS;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E51606A320
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 15:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E51606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsVmjIPS
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b563e32936so6126963c88.1
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 07:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050860; x=1796655660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0SYrjra16YSSmcn2guaYdtbk6/yWbUZa/pCPpeG97M=;
        b=KsVmjIPSWaykEenk2xkUzaQ60nZJQ7tomPT0Vq15+lzTRyS9kBy/D3TXrC95JDlEPI
         CRL32iXgu8TjfrMXL7IqAcZGBuCjkRvWTT4MdZy81hlBxIj9kdZrswQFedtAukUtGkJt
         fOm3iM6vIPnfF6gY95BkloQyUlfg/aZ/XjPmGZ9yuvSzIrcHOH1vP/LMpzg6e95gLiws
         YHWo08P87jXWGqQrHKQvJBdUm6fx+oWpD/yRGwK5rc5xOhTgNo1gvBPvoCAAeTDfjQV/
         CXP2HQaPwXFcvHEoTG9mZlWVjrKFUitAZ/6r8qTc+qdv6X0AVQ06M4GDFOkBIGrefQyC
         /SkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050860; x=1796655660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0SYrjra16YSSmcn2guaYdtbk6/yWbUZa/pCPpeG97M=;
        b=N7RoAlV2jP3cuNn5hxMiOMW40G5ofwTycBkd5uwzVWB8VMwBQGr1yweYtfim66qM0J
         idnNk+kl0KJ8bqstInXIUtSKXCv4Nw3EFDkZfEaFZAH7OkLg8l1lJvK903c2Am190M6c
         eL8g++U79DjADOMJo0hjbilGW+Y99hesZ4IKf+eSiYq1YeEtrN9kzGPBjn9YYBK1LOW9
         DS7WahgUG3opV7cEIkvCp5bJ2XdisM+T/zbURzzW1McXH7GLgvhhOnv064oHzM7x9maP
         OHGiWTR1x0Zw0aouYy1bbnuslW74Y0uFcLms/+mmjBFrpltyjKrNdlxT26oWZzrfyMFW
         2Iog==
X-Forwarded-Encrypted: i=1; AL+hErGcZ9yt6SeFiCucpLekYmUFOvY3ZYXiBxoPJiHFvCMb8IGqAVjIVBePCiKse6x6EIch+l2sBznXLHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LF+hXH/+RdyKKahTmXp1lDxh5hPUfBdIxyGafDb9p063QgLlb
	JBmFoG0AGN598u6gxdbdA7hXRi3WOeGSsjBjAiH6Uf8+kcDid4GtDYM4
X-Gm-Gg: AZFdTZeUIhbJYccEvtqAd/TZac922QDMj9ad+WXjSuAFFQOB+iCKBR8GYFH0HqMWTYc
	5uN++hZRAdJm1QSEpxbQDbruda+wAX1waSP4LueiheO2RQpH97YJYHvdM1SbtEXsNmsI6+UXuI8
	e00qwod+aVop/jBXo8lzbrP0Q29u6kaVgawzhGyBz159utvKE+cvp6fZB+eyNAhZSvFGXUL4mpz
	WB5ZtMjQXwRML3rZqN/LqVqIi55hLoip19SCUKe+qq3/aYbAZ1lSLYzUNfuFATkcvgvi/BC668J
	lREdXbj2lmoNmYpaRhqZveF5TRGQayHcG4kyyCp1UvTIzRtLM73QWvqHYKnIKDQlr7ZlCnbx9BA
	sdkeY2Y/Xq/zpOA+AnyzI1pjQteketnBRsApKThJ5YwJS3+KPICIkXA1/VBdcorexNm8sIBUGkt
	jWNM3YhSn+s0giF+UMfkINWblU7edNXH36dT4LqTSwkj68ILbeEvRj2IudF4tfwWzN8Bgj1mQf2
	UWFpvf1M4EkQiELPaU+nLL6n3NX8kXrqDtSCugFaUTxvulCCCBYLX/f2CFF1+4Ffyf8QTZmeTJ8
	SOYsMNvclLOY0a+TMhGqZ8bo/r6VSp4guSfU4jEk8FAercGC0bb4B41H6F7nWiCw/MMGbXaSSoy
	QzrCvCO8/I2uMva7wj3JRG1VV7yw7w89x7uloS/Xl0crx1a9Br9a2jAh1XS8NpNFKXrFCZ5vEFC
	0HfNf1hyIth5vUvTrikr+1T62OyCMEAn/aLSYwCTBNuw==
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr34294096c88.28.1796050859441;
        Mon, 30 Nov 2026 07:00:59 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm96329171c88.5.2026.11.30.07.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:00:58 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-kernel@vger.kernel.org,
	git@amd.com,
	amitrkcian2002@gmail.com
Subject: Re: [PATCH v2 1/3] iio: adc: versal-sysmon: fix race in interrupt teardown
Date: Mon, 30 Nov 2026 20:30:51 +0530
Message-ID: <20261130150051.168757-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130101937.1022383-2-amit.kumar-mahapatra@amd.com>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com> <20261130101937.1022383-2-amit.kumar-mahapatra@amd.com>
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

On Mon, Nov 30, 2026 at 03:49:35PM +0530, Amit Kumar Mahapatra wrote:
> Mask all interrupts and clear masked_temp in the same irq_lock section,
> and only then cancel the worker.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
