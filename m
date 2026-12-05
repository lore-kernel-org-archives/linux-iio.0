Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514985;
	b=yBJb6nKqsxCRhsFCSdyBiprDKgKAe8XEEn51hxIYtnlGFM5Du0G7cZ+7EncEiUdyXzh/
	 D829pCY5jXSbyo7h3VjEJPS7JRuPowx+Wlurs00JRtWppHHf/wbFY3yzqQcv2HOQrTq2e
	 KU4hJZn6vEn+Y+ynRAj4FIWZ6dKGT0iLaxDR9frdZayiVVF2SyfutYl8z0Bwk4Omo/PSq
	 Jccap8ORR+hqIheMcVCH/eHduh/fIBxXdsIBNYFat86ZBa9a3JAl+R09INgZ1QpW+bP+P
	 psUTuXIZhA395fqTKx1HHLGXkb6V92UFfofsJnoiVteQ3aB/sYSPWqrqbI+W6xry0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514985;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SNNet53TzYJ0rPXrtA13jTr02nf7jTFqNfg0NzPRSd8=;
	b=f10/PQpIfDI79Giv0reUATQzdEb4HK8DIAVacgOs+FQQGbw2jU2ZYOsOtQGyLh/lGsb4
	 cZ2Qi90T2Q8jRrvuFE2NFDARjyXA7GPJEHVNOvpyzX+0HnrnVZeh4fV7mtY25JiNj9dkh
	 0QFwP8HmyGO2K37Ys1Bka5UiwidomXQT8HiCi8DhQGlHYBmHuy8HEGG7AT5DIFkNh1ys3
	 dCMS+8fBIWo6hZbgtFEGoJEc+mK87lDetJLs9KvNV3CEz9xUanbvYWnI6mIGjZ1V26k39
	 3xd9gJJuqbblep/oZLKrd0wA2TUEndNFB1Mvvq5eLVvKeQwaQM/dV56rzieU1UIFXPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDMY5rux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D69606A31F;
	Sat,  5 Dec 2026 23:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDMY5rux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF0E1F00A07;
	Sat,  5 Dec 2026 23:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514985;
	bh=SNNet53TzYJ0rPXrtA13jTr02nf7jTFqNfg0NzPRSd8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kDMY5ruxXwyL8/o1bcoes2Z98AYSBoR23c00p0/OF5/M7eTgbdyQcGpuiTHF6N4Cb
	 h1QZ0dV2d4SDgdprtNzBFNZPMDi9kLRRxDIbRnuujcR0qAMsqkVaNILiNNzzjuLdE0
	 J/n6sXuYznC67NQAgXwTPfA8gdgDQJP4GF2ZODejGTLlsdhPtACeHhTbVnwvgYZlMM
	 DmHK8oDgdLa002wsiHsVrLU6RII+5n4qDLiQUfLV+fb/0b9OY7yGpK350+XqNnGALq
	 T30L2CMOcW8KjUtuMdDez7Siy7yeF1rcSZEzKOfAgHhYNWCwHqrARZYvJeJuCoNcxI
	 WkrIiZSk3X/oA==
Date: Sat, 5 Dec 2026 23:56:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Eugen Hristev <ehristev@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "Nicolas Ferre" <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 00/18] Add thermal management support for sama7d65
Message-ID: <20261205235620.07b711f1@jic23-hlaptop>
In-Reply-To: <20261202070458.87970-1-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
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

On Wed, 2 Dec 2026 12:34:38 +0530
Varshini Rajendran <varshini.rajendran@microchip.com> wrote:

I looked through the bits that are IIO related and all fine other
than the sashiko feedback.

I'll mark the series as needing revisions in patchwork but that
doesn't stop me picking it up if you reply with why sashiko is
wrong this time.  It is getting ever better, but still makes
mistakes from time to time!

Jonathan
