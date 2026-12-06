Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601118;
	b=3A9Bb9MqBKj592f7Y1gV/0amhipd004T5YIq9mms8nlScCdXXVC1wKhaEf8U2X54hW+e
	 LBgqcJl3Y451ieaDAtE9ZEhB7qgRvfd6j6uIZjE8RAXXvP7WmzStstyzlgwMKUGYGaKzS
	 ugucPMYdA/nQUHQVWy/NTVKi7ehlJyip2rUrGU9KQgt85TDmVLKNFQRhsOZ2KfNrDlzfO
	 isT+/lZc+uh53i7VO1XPOnmCGbJpfqB4tFRvOclAzRLLgirjj0dletTK6Yu0BfTWwk4Eh
	 g4m3b9o76fpEPONHjVQwqGYjOHVrYrFwMwX1ns/roP7A/9TVlD5Jk5pmR1RtTq0MC/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601118;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P1kajeoD0zAso5WSoAuZlxYRyFUEbnbFqciPOEt7r2M=;
	b=g+BVsjJhH9vjrvWGMTTilonKTwZAaLY7EnQOCL0HHipVABYpHvt/4hmaOGQeXrF72wuu
	 nDc9BVcMaK+Mbp1nwLbLe0vLO+qHQoDgcO4rsrRwhabUg4uvH61dtxssqFZGKp35ZYK0N
	 dL0yBl4jicCO67VfuQNOsOmVCTrDUzbFsr7CgZ9Y7ljYhQbH8YBF2zQuH74rt0Bes/wmD
	 gxaJYFa54HIxo/ruNty80l24LjmxehOlmi40Lo6VIsLqXJvBuLqQYZUM+WHvUtGzBw4v0
	 xJxo1trTwm8bzP3lsTe1p1uWoUi3KtpW1yhetRJVLP2z38pR6AqyKAwG13TVpZwpcKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0hI4JtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75605606A6A7;
	Sun,  6 Dec 2026 23:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0hI4JtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F3B1F00A13;
	Sun,  6 Dec 2026 23:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601118;
	bh=P1kajeoD0zAso5WSoAuZlxYRyFUEbnbFqciPOEt7r2M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l0hI4JtSyrKaCqPRA+xi00/bY7IeqAQ6PAwIfOJzUNnW3YcIGtOQKx9KhnuKrfwJA
	 h90R8/W9f4grRX85mJOlgrYfEhKoCqqpTv62ox+NuT1NbTenE+D/vejNKC1SFjP+78
	 490v+VS4791zY+M0WmgrZe9LT4Uk+zeVAz+yO9S3Y+I5JREdzAvdDWrM6b2sykfRX2
	 CYXzuL+odmf0s5vTs+OEHIOf+BIzi/CYSN7CxG1nz4ngymzt3Vr0M5qD9TpfW5/h5l
	 lFhcvh7dxDj40zalyBQG3KG/rTDfn7ggdJZwbtgmP2Q2/9AQHqMtEbbgduoo4S15Le
	 NrTPNtx7iFSGA==
Date: Sun, 6 Dec 2026 23:51:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Viral Patel <viral8854@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>, Victor
 Chernyakin <chernyakin.victor.j@outlook.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: magnetometer: add Infineon TLE493D-W2B6
 driver
Message-ID: <20261206235153.6fa0be86@jic23-hlaptop>
In-Reply-To: <20261205-tle493d-v3-2-19fc44f81339@gmail.com>
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
	<20261205-tle493d-v3-2-19fc44f81339@gmail.com>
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

On Sat, 05 Dec 2026 12:51:25 +0530
Viral Patel <viral8854@gmail.com> wrote:

> Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> resolution and a built-in temperature sensor. Communication is via I2C.
> 
> The driver runs the sensor in master-controlled mode. As /INT is
> combined with the SCL pin, the interrupt and clock stretching are
> turned off.
> 
> Communication uses raw I2C transfers rather than regmap. Once the PR
> bit has been set, a plain read always begins at register 0x00, and the
> register address byte of a write also carries trigger bits.
> 
> Channel data can be read through sysfs and through a triggered buffer.
> 
> Datasheet: https://www.infineon.com/assets/row/public/documents/30/49/infineon-tle493d-w2b6-datasheet-en.pdf
> Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-usermanual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
> Signed-off-by: Viral Patel <viral8854@gmail.com>

https://sashiko.dev/#/patchset/20261205-tle493d-v3-0-19fc44f81339%40gmail.com

Some interesting comments.  Not sure there is much we can do about all of them
though given the unusual nature of this device!

Please take a look and reply here with a brief answer to each one so that
we have it for the record.

Looked good to me btw, so with those minor tweaks Andy asked for v4 should
be ready to merge.

Thanks,

Jonathan
