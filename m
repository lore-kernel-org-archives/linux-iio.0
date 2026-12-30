Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658226;
	b=u4zPD+t2R+a+IcwL08qV5jGYKdYyop7OZA9xrOylR4E6M7GtjoEziVHmb7pWiZj/unaN
	 TIGuTsmTL3Eyms9EYyPc20T1sqYJdUOXVJ/6HTj1CrRKO4FIYpzhdVb9T3FeeXoaC3l/d
	 8ARy5eEQBevsVWTIFFNdxWo/8KwcSd2Gtbg0WyZm9VN6QxEmnmdcOQ6yxRh3QIwdC53CB
	 933SfOsgd1Or1LBIMSqi/l1qegTGqs7aFZMDotbXM/TwbiWIC1Nel/V2JNLoF4RIJDUIe
	 4GH8RMNHXU4x6/0RHoNXw3FOUukiuc+zSdg/HsdZB37wXFTg6RVN+tWAqrT7itXd2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658226;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZvA7oIb1UyoWiUxCHR5j4fRaBbtIyrBQ2C+GvX7mCCg=;
	b=rbCE8ROJcxZpjXNrvHXSGVjWBgrVWdD+AYW0KioXcUHE6M3pFs6b1XIkXmE9vNh0qka9
	 iXZDGmhFB74e0M0gbeilNNqJhtw/F0GHvxotefVcntyBiBE4S1/U3q/sfwDgbaCpVcW0M
	 zLPFnlRw12tqvpgSja47FFu/lUWVHD8qr84hP0K34iZMQy1BwVCBsG/ueXuQ8b2ON2ULN
	 ZjpVnS0ZQb/+kvC1kfC9vtQcwXFIRCoICi++Ulr7/tjk8MkzQZH2XkOYP3oxMnTZsHqXP
	 U6Zx2bcCvNzKqzjU9hSVA8ifmF7HkQV0bVzKVPAS68YJJ0nS9TFGAVlyyvHPYpIVzuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3+WHN4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570BC606A31F;
	Wed, 30 Dec 2026 19:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3+WHN4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414D01F000DA;
	Wed, 30 Dec 2026 19:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658225;
	bh=ZvA7oIb1UyoWiUxCHR5j4fRaBbtIyrBQ2C+GvX7mCCg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=A3+WHN4uhYkM8nQNTz7VSnqF/JawUB+98sneOgu2LOXOMgn+9gSkGukxT8liHHYFU
	 Gj6R9fuHS0CZAFgd42Lkb7o/rHeIss+hVrn/c0we+quIcyoNWokn0pFhHEPHjvdCl7
	 PgiN7oLfKYK5k/XqzvhJy+BKFQQyCFBPFuAZ5GPy6xklcA3rg8Q7N+KTDiaq4kXLgf
	 /5xRyAFoXMvlJKgrmm6QpREVcBTv7q7vP+7zfcfeMVKl9ytz3zKzH5okWOyiIA83u9
	 D62/fZGIQSqQ0tAVfBTfg1VV7wRIvGSfEV0cv48DQlf2/k8IjkG7FhpqRYgDSX2jRu
	 HPpZQtgXD2pjA==
Date: Wed, 30 Dec 2026 19:16:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 0/4] iio: adc: mt6577_auxadc: modernize driver, add
 efuse calibration and mt6768
Message-ID: <20261230191654.0ac79769@jic23-hlaptop>
In-Reply-To: <5a862955-f9a3-494f-ae3d-dc9f8f9d41da@collabora.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<5a862955-f9a3-494f-ae3d-dc9f8f9d41da@collabora.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 21 Dec 2026 12:18:44 +0100
AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:

> On 12/19/26 16:04, Roman Vivchar via B4 Relay wrote:
> > This patch series refactors mt6577 auxadc driver to use modern kernel
> > APIs like devm_* and guard(). It also adds calibration for mt6765-compatible
> > AuxADCs for better results. While thermal driver already has calibration,
> > it applies only to SoC-wide thermal. MediaTek boards routinely have
> > external board NTCs connected to this ADC. This change helps to provide
> > better thermal reporting on such boards.
> > 
> > Tested on Xiaomi Redmi Note 9 and Realme C3.
> > 
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>  
> 
> The entire series is
> 
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Treating my comment on breaking up the modernization as a 'next time consider doing it
in multiple patches' comment. Applied to the testing branch of iio.git.

thanks,

Jonathan

> 
> Thanks!
> 
> > ---
> > Ben Grisdale (2):
> >        dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add support for calibration
> >        iio: adc: mt6577_auxadc: Add efuse calibration support
> > 
> > Roman Vivchar (2):
> >        dt-bindings: iio: adc: mediatek,mt2701-auxadc: add mt6768
> >        iio: adc: mt6577_auxadc: convert driver to modern APIs
> > 
> >   .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml   |  22 ++++-
> >   drivers/iio/adc/mt6577_auxadc.c                    | 110 +++++++++++++++------
> >   2 files changed, 103 insertions(+), 29 deletions(-)
> > ---
> > base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> > change-id: 20261217-6768-adc-fe52a201a959
> > 
> > Best regards,
> > --
> > Roman Vivchar <rva333@protonmail.com>  
> 
> 

