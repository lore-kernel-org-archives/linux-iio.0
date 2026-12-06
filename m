Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594134;
	b=kF9zGsIPqwE+T8v8BLFcwEaa5iiepmiE3rAr0vxMttNlRq+SU92lrnsSjxv7c+0EYIsl
	 MtVPJ4bIXAjn+Kgb37TXEgGkjVr2xFRd9oPZrhzHB7PL1TIpqcOsKHguobv9+EFR7S6gN
	 YloEcD3v3/MI/kVnO6RuzTZjOVoJZlVFYs544B4WXxgPFW1D9YJLdJJ4WhFloAMRvCoCH
	 UXmmxtBdZIxwKlFCsz21CWVjxEZTX92N23Po8/K9o0GISA5mHcMETf6whAizqOvPRGqYC
	 ZJA+SZeWL+69mtIC4y/lhVv5RjCl78fhifSUyjAbNIksG1UM4vR0aDDKc7A4YukDiNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594134;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H4fJfXMGJwkqwWzcEP5cMUUcor4tG1k7FzS7Lp75N00=;
	b=GI3vEexReEXOd/NBbiiZazjq19SgR2a7/g0q//GL676ZGzaQj7wZvxLnKB/S+OMovJiL
	 KMXhkB7H7ZyK+RXvyjzXi0LOvuBMMclCo1LpuOKzG9DiPEwOGquZ4uloMyAZvzD5epqKN
	 F4hiMGFKn5y/J/VU0hauyfLI0127TZCn8LiF8uuJODoESAGWv/Vch+e2IUZiyJzdHCz/7
	 n23pn5PIq2gQj1sdNK2C8AMqARrXeQUmnsOdFKNn6ZbfzkAijUQW3wWSGEaY2x3wfueQn
	 kSvWTp8e996paPE9Th6pCjbjkh0IMkYVn2sgoUt2AaF8hXBQg7NEOHXtPfeIUJ8+obQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BH/JcL8O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A309E606A324;
	Sun,  6 Dec 2026 21:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH/JcL8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1931F0092B;
	Sun,  6 Dec 2026 21:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594134;
	bh=H4fJfXMGJwkqwWzcEP5cMUUcor4tG1k7FzS7Lp75N00=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BH/JcL8OJ+cy8dhhNTZ00VJY7XhC4S64hMZnJe4z6CFxzW/WHOsdHuHO8ZuthKJUD
	 bfOj73Yg519T4OKjmP/OoAajIRhpvQpW6AMh8FuLHiocPK0aTn7Oqf1cJEUG2LrAeF
	 ZUTSWfDAjPXi0gQXnFSJhC9OgjuiJZJ4xpUCCiGiLr//VZhiqU9wx5+48eUtJ6Td42
	 8HadD6YLxxCukN0fUMGyujUuk6tSkUXvt+3tcJF/467UGDr+FNqQHQzlpAXr1zYQVn
	 xdfergFRvUk7Hq7nHagmqoK3XBYZyVXgv6TWXCCgKZAKcWBI1rUCLMWFvVlZvS5HVH
	 8JCqePnFMsMVQ==
Date: Sun, 6 Dec 2026 21:55:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: NanamiKite <nanami@yosoro.hk>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Message-ID: <20261206215527.69276a6e@jic23-hlaptop>
In-Reply-To: <tencent_022CC05CE10211C280F48ABCE864A0552A06@qq.com>
References: <20261204085504.184447-1-nanami@yosoro.hk>
	<tencent_022CC05CE10211C280F48ABCE864A0552A06@qq.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri,  4 Dec 2026 16:55:03 +0800
NanamiKite <nanami@yosoro.hk> wrote:

> Add DT binding documentation for the QST QMI8658C 6-axis IMU over I2C.
> 
> Signed-off-by: NanamiKite <nanami@yosoro.hk>


Just one trivial thing inline.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index ee1adff49..2166f80a0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23143,6 +23143,12 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc6308.yaml
>  F:	drivers/iio/magnetometer/qmc6308.c
>  
> +QST QMI8658C 6-AXIS IMU DRIVER
> +M:	NanamiKite <nanami@yosoro.hk>
> +L:	linux-iio@vger.kernel.org

We have been a bit random about this in the past but no need to have the
list here. All the tooling should find the top level IIO entry and +CC
the list anyway.

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/imu/qstcorp,qmi8658c.yaml
> +
>  QT1010 MEDIA DRIVER
>  L:	linux-media@vger.kernel.org
>  S:	Orphan

