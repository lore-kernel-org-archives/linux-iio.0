Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575481;
	b=kOZ1t6RaqfIds74D9iTI5845Za6o5KFcrmZFkLRgyML1aTo6Y/r5A43hudDUGKrkSB8x
	 IOPVE2luPqyoMXRljon0sBQ2Fk2gUzU9qywY8c+2ksL9yJgnWWxe9MC9Su0mTJtIrinKK
	 qIYtguVZCtmWaM1LFXf44ZftO+J+cm/tjG+WLnc4uZjTBxESb/jl8rcs9Kh3roQqw+1yi
	 nBWuXxvPVMyec38L2ZZ3v4DLEh9OIucHpw1IQt9sv0IWa9Wx8eBx83XvCe3c7T1mvckyJ
	 +aMf5JJgHu1ecL96O4MfyvG3fY9EY8/Wql7vzlTKds3LG/mMczDUbNzCJG6wXgFeqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575481;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6yNau5xK66ZTrM2cgTwmeK+aLlaakPuEVPxkYhIequQ=;
	b=nFsNlP7kYVJr0EOJ6L4p0Im3MlMZrkilO1evCVIL814V+XcmJo2uTKmY7HafEI8gVPtT
	 yVY96fihxog/2mOuFdYXz2LhUCSD1+DN07iYBJxGF/FMALxneCay0kv8IVveXjD9ro6hp
	 4ddMUEPo2uQf1vcOYoICGp4kIMYukExP/4hQFh7IAUgDXXJh4yxlDQsU9Zt+JuYvpVHYN
	 R/wOxsy7Qv0bWkvxcNr/YyhfNcKaHi4VVYBQjjz0P65gu4qbMNv44G2ACZob+FoOumXI3
	 ns6Bt2tVzpBlq1aEJqjDHJTm+hrpVhEDYPsS+Wg5uzkSyiJglRwzyvYwEP7NLUl+eJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQuSqO8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE2F606A31F;
	Tue, 29 Dec 2026 20:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQuSqO8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4580D1F000D9;
	Tue, 29 Dec 2026 20:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575481;
	bh=6yNau5xK66ZTrM2cgTwmeK+aLlaakPuEVPxkYhIequQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hQuSqO8b8i/siR4DxWjTZ3Os6dXD//DXR4VlNd8faREXen/KiNNSIh9PQrHyVXeIB
	 rzJfoB5OWm1iR+Tb7jwOiM1ljKZhmFSpsTAb5Swwez9b2mYZuOZfA5Iv4ZbHswrBHZ
	 MiTN07bREXMmEgWhL3FpwBGAIR2l8+YHgCYZxX5Q+NnMiGz+GTkKiYJihnIHhyNuLF
	 ErNiTtI8Q3B1F6s9HreQhEsGxvnCxmJvfT5t9N7q+S0KE8op76sq6ITrWH3VzyikSb
	 xLhjeHGz94NFXYEWI9DZ40HqCJxcKiQOEe8n2x9Ojkc6o88kJorZcXMY+FJJvy7/Wy
	 4iSPP3KDiVxsA==
Date: Tue, 29 Dec 2026 20:17:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 09/11] iio: frequency: admv1355: add RF filter
 control
Message-ID: <20261229201749.7ae10973@jic23-hlaptop>
In-Reply-To: <20261221-admv1355-driver-v2-9-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
	<20261221-admv1355-driver-v2-9-c8e081967204@analog.com>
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

On Mon, 21 Dec 2026 10:16:04 +0000
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> 
> The RF signal chains have tunable filters to help with sideband
> rejection: a low-pass filter in both bands, with 16 settings, and a
> high-pass filter in the high band, with 64 settings. The datasheet only
> specifies that the cutoff frequency is inversely proportional to the
> setting, with no characterization of the cutoff for each setting. The
> driver kept them at the widest setting, unless set by the filter LUT.

That's silly. I guess you had a go at getting answers from hardware folk
in ADI?  I threw it at an LLM as I'm lazy when it comes to reading datasheets
this long.  It said see figure 18 and figure 27 but that at best you can
estimate them from those. It followed by saying ask Analog Devices or do
a full characterization of the filter. 3db indeed looks hard on figure 18
for the lower index values.

I really don't like custom ABI like this. Our filter description is
simplistic but I wonder if we can come up with something better that is generic.

Jonathan



> 
> Add the filter_low_pass_raw and filter_high_pass_raw attributes to the
> RF output channel, with their available ranges, to set the filters
> through the bypass registers, which have the full resolution. As the
> cutoff frequencies are not known, the standard 3dB frequency attributes
> cannot be used, so add unscaled variants.
> 
> Unlike the other settings controlled by the filter LUT, the RF filters
> keep their bypass while the LUT is enabled: writing a filter setting
> then overrides the LUT entry for that filter, until a filter preset is
> written again, which takes the filters back to the LUT. Otherwise,
> reading a filter setting while the LUT is enabled returns the setting
> applied by the LUT, which the LUT entries hold with a lower resolution,
> scaled back to the bypass register range.
> 
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>

> 

