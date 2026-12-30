Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639713;
	b=fjfvcc9X1MjDxr58TSXaV4q0ayMCWTCG1u0D4yj+cB+ZwEhqn3FZppf+6t8L7IBG6HQF
	 8iTcAswL7tzaUo4n5f0tCwSIz3WjYlnypw7u35qJIm0JC6jyq+asBorcgAWKGxm7cgpYu
	 mWqcY0wDu9NveWhCxQ3DxqN6eCdQ3B+TA/GwFN8MaBNqL0NZDA9QbhF/GMRruh+/TlQiy
	 4t0qvnOSc5QizcwweoD+WiAqU4t8L71cWw42c8kzHO7tTJlCJR2x732cEcUI/xcmWGRET
	 COP87ASw1Q5SDxXbtLNe0YMZ1GPcDc2uKda7dc110Kd5Ydk/r9C+VIz/Bg3xTENpgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RFuLXb20tqAKrXLdtFWvVN6Pfj7Ia4h3+QYhskJ6o2s=;
	b=OuGM8U5eePjDn8Zx5k/KJ132lUteukw1DrB9CMs3xwUXggexLmiLYmDTTwM1jmjCwAKr
	 EmSFet+gKJuSxHLdVLlpglMge5TpimpnE1Jcp8L8yApVNTVX8HRyBerLv7tpzfNlKS/ms
	 NGG7kfDq8FOcqXDCNzS7adX8/Ip0oKSWrsEKF+9lq/9gczaAusRcTC1VSHqtOfLiQ753n
	 vxdp8Q/vmxLBDZKam8JIDn/BVnqM7riqhgLsalYBXCPc445JmBZlPVj2IeDopUSgSmwod
	 /l+WlijVRhVnwS98aj3Anc58+8CGoXKi3FnPZKO145OpSNDriBm99XZ/VM6LZNB09OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+2Mvw2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1772606A31F;
	Wed, 30 Dec 2026 14:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+2Mvw2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90BB01F000DA;
	Wed, 30 Dec 2026 14:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639712;
	bh=RFuLXb20tqAKrXLdtFWvVN6Pfj7Ia4h3+QYhskJ6o2s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P+2Mvw2ekYYx0RbQEh9Rf269VYnaChzTAGEGn9VvCKG9QUcl3hAEkbcMfAsVML5h2
	 SEs9A6MUmqtSkyrB5kXznyAu4t7ITXNHgOCXRmpufMnTZlh2lemfn7DOnTmTGe8dvu
	 07YVAYyc9E7FYQ3WJatsxNyesYpgeM9qXe1CHC1t9a6qveCerSqpw/lwaHNYLED65b
	 0z022j5Q0Rge95yPzaMTRG5z777CJ0zOJeW5q3B6YlbnnvNNoP7qv5VFfUz4XxXoeS
	 g3UoL920Sx1gWKu+06LA2A9neZ7zhwG21HJIoc86+aNc3aYll5vSZ4ZSIxOjOPM4sf
	 /fpaxi2ISqrnQ==
Date: Wed, 30 Dec 2026 14:08:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 2/8] staging: iio: impedance-analyzer: ad5933: reject
 frequency code overflow
Message-ID: <20261230140823.379269da@jic23-hlaptop>
In-Reply-To: <20261214145256.196744-3-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
	<20261214145256.196744-3-punnaysharma805@gmail.com>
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

On Mon, 14 Dec 2026 20:22:50 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> The frequency code is masked to the lowest 24 bits when it is written
> to the start and increment registers, but we don't check that
> freq * 2^27 / (MCLK / 4) fits. With a slow external MCLK the chip then
> runs at a different frequency from the one written.
> 
> Add defines for the 27 bits of frequency resolution and the 24-bit
> register width. Move the conversion into ad5933_freq_to_code() and use
> it in ad5933_store_frequency(), which now returns -EINVAL when the code
> doesn't fit. The 10 kHz start and 200 Hz increment defaults in
> ad5933_setup() can overflow the same way, so fall back to the highest
> frequency that fits for those.
> 
> Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
Applied to the testing branch of iio.git.

thanks,

Jonathan

