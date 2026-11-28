Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795883355;
	b=xicVm6hVwpBaDnRY0dt+aW+W9MZqCS85TFs3mpmvCG6FHGOiWe683BFUSciJt4iqjv2C
	 LDhKC21TyJVDxMex6gwFeYXFrzVTkztGPQGs8ntNDcDrcSNb4Vn0ZXA4QSFbW/qjq3cuR
	 pNJQoWkqmfAunJXrblmHDzjwJuQzwIjEO8EwnSGhRqLNW2nrUF16m8uarMKjzMjeZUMox
	 ypt8fMtNbs+BAA10GeMZB+x6RngJ/iH1SPnuvySx5ScCB4nfpIS/Eev1lBU4+RAJ4GMZD
	 gvIm2JR0kHXW9SxUcbQdZOKaY1Fr/QqdfeUi5mLTkWDYNUpw7Mp9vzJ7ujfLaxVfebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795883355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
	b=ERWYfu7iu4MSCBQm6cWGZRya13viWYKDvcFTKJvcbWmxsNojQIjL5BkRb9exozF+2Wj6
	 ibBy0NhYEr65h0N4vVokL8JOREnIrneubGkOfUPoF/7RFKMZKfzdocAnej9hEJJ/luHgP
	 +QIJN7UjlR5os7k86ylmJodzUzgmHcMhhnSuvUJm0qgnLRN1YbSnSFyH0uXXFKcoBwxkK
	 GiR8tuhw0O9iouBXo8nJ0WnDucJu/Kd9dYRI9emQOxVZFs7AiI2+CVIV/y5twq/HJ3qXh
	 h6HEq9qExwN5PJcyeKzZQR7NWJSx986BXeLfTPbhrrb2Uuj4EDDxowztHXizqP3sCkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzuawVIE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCE8606A33A
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 16:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCE8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzuawVIE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso3749296f8f.1
        for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 08:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883353; x=1796488153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
        b=ZzuawVIEqoOtwVKzR8+w8mszNFMHibEotHrq2aJaOnOn/Vj2bVZkt1pQvpwdcm7Odt
         e6SbeUMavyPiQBhSabB50iGAK0pyC63vk9ydNPT0a/SHTaRqLznkLXb/UHeB7zyF53UD
         0Jlt92nLqf0UhivRRLQoYEgWa3GTibamHVXrFo0jHaiosF4ZhAAuBU9J9r59xFceOWyr
         AAWEAPGWRoL1VU4oL5FVbFVelgtiItKNF5SJmgkmgCvKc8wR6V5xDHK12H+Zk2zuIrpi
         3XfYtxvnYINN5Fi7nKVf0rz0jP9saAXjy4OBYQQt7uI0XVj7LCY0yHMuxpwAeKvsU8KX
         a4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883353; x=1796488153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
        b=qQGDx3kEcwiXobundID5rZRNbQ8Z8rSNX1Da/TlfWDVC/VxP6/hO85IgUsk7IgjpeR
         A7vzSzOjiI+gsa7R2zUQKyWd2SoHqAq4m8G3JEKsfSpgJ/SGFEtvsEcRu4FMwVYh6vZD
         /RPN2qBuPqnsNMbHonEOlNzRbTKfEnS6AzJkCNv097f8RZht2ojBH7wLNsQtZpFwuTSD
         yTxY80PI22RsiT0wZnuUA91qWCF6Qzr7FrxrHCJfmNrLglStE+ZKPOb2w7tUthvBJgGA
         XSPNj9daDv/OdxSz37soqY1Pa3VJ1YFU2e41FAFEiAczt0xhw4xaVv1uSj6/31qrBbzh
         XlcA==
X-Forwarded-Encrypted: i=1; AL+hErHcGNPlOOEPnevu6CBW1DprU/DFlmMCe2sbrnd4HqdvbfA4Mnfgoil5JwPhjSkCbhuXE4LdigOPSys=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZJltvDSLDeQRW8LTrJX4hHmShwp2uDv3xZ3DQNfJsLxueITMn
	LwFHtCg9cIx6rUkAuIqwCQhkFDFz4eiADeEZVToWG02pU4oQrE6vdmYl
X-Gm-Gg: AZFdTZc4cT+RTgH3b2cMS12k81/yHZk+cviA04N91qBrMZPV2qhLEnFWw4mYTrqymyl
	ByP/S7WP/a8PNO1tYzvCU0aczI3pR1A8r6G65biHCDHPtKTj9h/Mm+gBZjnxvSU129NNBB1cae0
	E9k3AfihBv8MTiZy02QFs3doz9heDziHiVOzC3pNgx5tLdMvUtcQxdVC1F3WY7vtpc9xfS1Wq8o
	l3ILfUalAfy6sCXWv4V2aqqBu17V0x7FNbwfqj3swsfMKGIZw2wnbYDehAOJS/Ie6sOEOQyrq7A
	3UdBsmmsQlnmBfwK7y6cJ1Z7jmQZcsQRQbxN+NgkLOVFz1HDOntaWp8OZttVCGSVgQv/74srs39
	nbaba4Aol+/r2YQn2rXTiHCQv7TjYZJ41KhevqmFnc/RNIZiWdEgkAP2rDpQK2ID+qaQPlSvADQ
	c2K8WhJu9xJpniSGavQ/6hdoQdXSD1cRJvRGLBzH2zSwQw17zJSvvnm5/cwrMMj198Z9l3aCWgc
	IEi/NoZsUZy/OdglQEOmV4L4gEklwrHZeJcszDx0qIexVx2iUo35M2gDxycUF4Ct22HWxAO65zX
	V0D3cepjW31NVSLOMi/zSYb0IQCbd7uK2rQPA3wwhkDaCaI79ObzwbTt/12Ad/WMbV+LFx03XHH
	DLPC23AmmojaJWIaeGO59KSfVeR+bXrZMeRygJryf38CYfw==
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr561273925e9.1.1795883353086;
        Sat, 28 Nov 2026 08:29:13 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm781525525e9.10.2026.11.28.08.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:12 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 4/4] iio: adc: Add the PocketGo S30 analog stick MCU
Date: Sat, 28 Nov 2026 17:29:11 +0100
Message-ID: <20261128162911.2534778-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128023333.5873929d@jic23-hlaptop>
References: <20261127012612.1589039-1-romain.tisserand@gmail.com> <20261127012612.1589039-5-romain.tisserand@gmail.com> <20261128023333.5873929d@jic23-hlaptop>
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

Hi Jonathan,

> I'd guess this is swapping ends of the pot to detect shorts or broken
> connections? That has to be on consecutive samples.

Most likely a transfer check: the MCU sends each value followed by its
one's complement. They come from consecutive samples, as you say: they
differ by a count or two at rest and more while the stick moves fast.
The comment says so; I'll make it clearer in v2.

> Does this actually happen?   It is fairly unusual for a recv to fail.

I have not seen a short read in testing; the retry exists for the
complement mismatch. In v2 a short read will be a plain error, no
retry.

The rest (loop variables, state in iio_priv() instead of drvdata,
named initializer) will be in v2, whichever subsystem it ends up in
(see my answer on the cover letter).

Thanks,
Romain
