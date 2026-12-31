Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712122;
	b=ZRaGr/rCkoQRjgwZGXwKa5j4N6YU3nqXuJnnsTbf9WQAlU+9RKC0/hl5lb9M1xlLYn5e
	 KZuCT1VcdSLXuCSnN9MISEMLURlao5MLpX1xb3DqT2SKQGgEZcziPIGjBVA36AdjddeBF
	 b6/Qx6DcxZ15wBryxjQVGkng+kdzUUiXHlu48jvc2rI7YpKL2Uvd/hAwqVT4aYmyYsGrN
	 726TYT7QYnokeQNWdq5aNIcXkfhZaBi8NzjdftxHCFhshS2rh6r92QZg99nShFhgNtRwd
	 t2SD2f3TjpF3iJwZJ2HRW7CiKzNAdl1Q0aYb3Cx4zkssFIbiLzOEIxQ50+dz67sZHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ffHBG29iqEJZA3XQXPd/kvkqbteOIMfEIn+zLmaVdcI=;
	b=D3Atk2tvZS913p1NB8l3g814laEUchiIj8XiTbID6RvCrh5OByqyLJkeA4/180Ws3PSQ
	 aKXBhGENSYSmPmvvo4wNaJr2H3w6mkY7PNt5l7J6InsET5a8QiiBwxhIUkzqLnMKBudA/
	 gTaC2Zhbl1+rH+pCJI1dP8DmjzZAG+uLoSXQJpkWTYC6ZEed6niYgn+q46OEJRfOvZlXx
	 NbKK563DyqDjEcyc5yMmmMtdf9VAwc64T8F5NehPONXeDcTNhmJbR2KZVppXkVgTSm4mW
	 hn1pfG2Jg3y67Y6F+wfctKOMSYq8d/mJx9TFj04l8b2tkncWPg3md6ekB07jy9X59qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/PiBdfW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B1E606A683;
	Thu, 31 Dec 2026 10:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/PiBdfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32ED31F000DB;
	Thu, 31 Dec 2026 10:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712122;
	bh=ffHBG29iqEJZA3XQXPd/kvkqbteOIMfEIn+zLmaVdcI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J/PiBdfWCFYC3glLIvyPpvW8/+1+g/ja/aehlvL4Zlt8euohUzrs5knviy4MuWdfA
	 AI0tbgSQGAfYfyX9GOBPYatBxKn4KhPShGl4/grwi7yIFv9sEMisaXyIh+K0WWHZ9m
	 cRRaZdsFrh/m0aZaOgn2jrZRV5cpnX3zwaBjwDDO9RPaR2MP0cWNS3oboXy/BaT6LZ
	 M0+Yzuvedk/tSCmKyHbo5wnAJixO6fToKIjLLPxZ1Hcx/1cxA8lnuwW4cueHOliHKm
	 D3Iik633tugQOg8OqZz1qW6NcqvBoXnqP0c2iiEApmnbLdspIBA6wXElPw7IAzBGaA
	 +5khMOdZcCDhA==
Date: Thu, 31 Dec 2026 11:15:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/12] dt-bindings: iio: accel: bosch,bmi088: document
 drive-open-drain
Message-ID: <20261231-vigorous-puzzling-serpent-9abb8a@quoll>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-3-jerrysteve1101@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230082334.1664618-3-jerrysteve1101@gmail.com>

On Wed, Dec 30, 2026 at 04:23:23PM +0800, Jun Yan wrote:
> The BMI088 accelerometer interrupt pins can be configured as open-drain
> outputs through the OD bits in the INT1/INT2_IO_CONF registers.  Boards
> that use open-drain interrupt lines need a way to describe this in the
> device tree, so document the drive-open-drain property.

This looks like repeating same issue as other IIO devices - device
allows independent configuration but property sets both at the same
time. This property form pinctrl is for specific pins, so using it for
entire device feels inappropriate. Not sure how to solve it yet, though.

Best regards,
Krzysztof

