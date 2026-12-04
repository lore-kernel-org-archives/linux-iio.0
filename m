Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=xLVQtf2ANKwOLxZdPdPuQhwy61hsCz66gVTOiA4Igy3TFA98kLrVWsLC3JHgg7Unw5T9
	 4cPRVIhSSbHRYD1ZYzCsUlxSQQCKYEegWU5kF5ddHj2e7T2u1+X6sTXi5pg+IA+GLleBo
	 x7/3pngEWkX8MU+Hk1QBrX6r/PPzHg8hD1ZXlPyPF0DOqQGZHfgMK8owYS74DbRMFpA22
	 M+o6YwA/8eVeap1afsFcIcy7/cL+GMhXkgMD75KtoEpGZom5PpeFDRdtdDDOxyoY68eYb
	 1lp60Mzp+LJlkOxcdLXct4esuRM4aLPHQ5FfNqC9PTYjgJDRBU09y2YfUDpy0ONWqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=IYixlumYkRQNBqHdh6bI9R21gqwj+gMyTHUhl6nPhKMY+XmlcLAL6ve9g9GQtZtvxzuv
	 DNTH09wUIqIdNjXAMmi5BTzHQZCCZyNbdFIKT31i0puR6ejJuzrt/jJWeh559D5zHG1hI
	 jxDbQuWZiQPCZl5eBWFGQzq8z3eTDj5nWSSLxsWM6V+i+txRV86Af148weqVnB9eAWKnw
	 s1nMLGlg+Vqau2YN6B01SDjDPb1um0BR0EAQdXzdcgF7JclciDUyjAvHOJGv/XiZ6QvbW
	 byg2s0AWMrmREHHr8+H97esxbjndfLXmIBVLyEVv7JQCHj3IVmv2AcQhkwnGhb/vVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5A6606A334
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5A6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so1927572eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=w+1GqMcLEimOhu7eLV2WnC9dAZuA1dWQovesZIzlLMGNSyEvqvXW4asOJsXng5f51A
         530Y+TrewRX3bzf8MbZkr8M/T5k2YGUXa2CILJ2siX/79jUGLOn38nOHxmvTdmPmM+6Q
         BiAgrlXglsyLxb6BYVDCKXHtvLdhnBfDlfP1A5PPUmBEckEo7TFhZ9nVuwktwomCqc+1
         l5ozD/5VtXTqx5ffxt4O/c6jBpgkaUdiNheOjqoL2zFhTZHebs3iEXPRdiVi8y3Z1gqx
         rFe4MjYUe3hF1IkdTbwm9TdcyB25i51Mqsh0a6pxJdmqLqO2g8ADEQ83JSnHIDG0o4Wl
         diDA==
X-Forwarded-Encrypted: i=1; AL+hErEKBnHf0tSyb/shCTRHZMrzk5OwcmtCJPKKjOhwriEZ3cxYkYoYAxRnKQC3SWd2H0GHWkyK/O2DLxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtjlrx4gV98cOwSKCTYwbUluq3beG854gru8f8EX+RIDQjhWpR
	jX15xhW1W16cPGCAmQRxl5SbHShlINBIqf7oHylkIs+W/dfAiD2fqY8=
X-Gm-Gg: AZFdTZcTjwHOaJGaJ/y1KN6dHeTZYBwx7ImkLVUspgOG9RTf0sCWL5mpgdKNsqxh+J6
	585cs71PiPSuRi6k0KYSX5bN86Uuxw/6NESNLyNNqP8aeNWQxWFkozdQCRgUKpMZZTTQVfdtgSQ
	VJfrAiau5osu1CVXKnzMnZNOZzW0VDJUZgZu4FtB6/kDEk+GuyR3hAA/Uc2xhCXsmYrNmzlECA/
	eAJS8qFiQwqkoe8zHhfruAnxiFOcqa3l3vVfguJ3HVD24NwjhhqsUQDD4UfGPrEl8DRQFwS8jpw
	eiRvtQJsXvl/P9j/OCZ0ocYOon7IHERqQKWoKlocp/UkwgPTV1/TMyowmdKoU9DX374E1/8Lb+4
	2eFmFZWp9i6JiQVgnpFPSKqLsGY7W+sshl+hXOWvbxuIwbLQdE6tbwE4qYwa5nujuZ/Idg+Se9S
	qefbGTmsQdJTTlYzueDRtPX9O/pcPCs0rU+tzxLB7hiW7Ew9V5GismBVQWrR8wbIweeuBsGrAwU
	Gkm4g6rRaXnwKpF+H1xIfxC9EdFMomOnbtamd+xwT6Yj8h31kcFTY06vsa2pr/ioWtIpqzziHbi
	XE6d+RWS9r3dGm+3db/SW+JaDvBHUs9mvOPttYuh9hH6vRoJYR9i/qMFonktzA==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
