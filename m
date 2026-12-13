Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135190;
	b=sc8GbtQ5Wqyj2HDCJtmaP9xVP+401mBnZ/It1qnEZGFJz8kTU0b35uTq6I8BtjkR4u+z
	 dQ4Vu588sEZzV4YFQw2op9aqmoorUjN9Ldv078/CZlc7k14jQu9ZoeQXC8ql6pGbmbmcM
	 Ayk9Cu7EJiciXWb8n7qrUzW+yutA0ZV5m6o8Ep9oZa7NmLiItpmKQAoSUxZtKn5fm4/7V
	 OIc9MGz3m99sGV6ANnh18WhBU252M3uCcp+JysoyzDIcc4ngc1y3eRpzqJRCVP9eeoN/Z
	 nUi8XoPDPN8zUhEt5Q7WyeiKGz7DACURU8tlksevSyMOdRi8MMx0miZIOV8typGECZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135190;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gcCCEAYWZb9Wl+qLCH5j+Ty4rV5ywtkdeV62LT5D+Ig=;
	b=b9MBuFvNObb4FvxdLA8xcs5GiwHQR94q5MmriYH+yFrmTf0ZZTvMT7YMteZoWe6Hga1M
	 cRJfMEKvj8jVLkqUPlMIPXH3+2W5QSe64KuVRvpk2EXahJgFvxBX0MNK2XRYvkYbriBz6
	 lM/LlRD3Cr4One+LU+/1K+UBcvIcuM80r0cePWP86cl4zF7PSZJVNJQdRqoQ5XYRo+QrH
	 aZ4RKYXs5p5S/MOufNnkNeiBkwuyk3Yp/9FpysUW+ktVIO1/Weg1fEtiFLjG+ywy/towN
	 e+aott55HtsN56KB5uMTAxiUHQabb/jY9BPkVqpaIv3coUne3Qe9TwSJ1TKURB/vV5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLEIUHwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E639F606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 04:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLEIUHwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3121F00936;
	Sun, 13 Dec 2026 04:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135189;
	bh=gcCCEAYWZb9Wl+qLCH5j+Ty4rV5ywtkdeV62LT5D+Ig=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KLEIUHwNAR7ap0zYmo442ZgCzVRAgq80o8/Tav0RYIisF4JgKtOVCJBgMRDZknwg1
	 McMRiVzPz4crADo4ftJOQE1+RaR96fqWhLhqerekvjh3kAkErFX4a37cHx2dugKbpO
	 7jqTFVF+4aLGMMEB8IoMDYDm4bWA0HBwRBSDnPiG4XgsrnP0aWgMavVszjonTflgY/
	 HkYTmNX0NahmT5/K+YS7k9KPon3H4Am3lqfcdWrNsHcG6Kcfvtlx0piXpxU6DZcu9A
	 Kto3YFsAllQsjeI7jB7hOfFebYsqDxR7sccAbZ5WRqQFDRUgfH/SRGKiVBZOrNPe4f
	 AHXIYKO2hAcCw==
Date: Sun, 13 Dec 2026 04:13:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: "David Lechner (TI)" <dlechner@baylibre.com>, Kurt Borja
 <kuurtb@gmail.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, Chris Hall
 <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>
Subject: Re: [PATCH] iio: adc: ti-ads1018: only set MUX for voltage channels
Message-ID: <20261213041303.0a254b2f@jic23-hlaptop>
In-Reply-To: <a22f1583-01ae-432c-af2b-0202bcd22431@kernel.org>
References: <20261210-ti-ads1018-temp-mux-v1-1-54f6bbcef070@baylibre.com>
	<a22f1583-01ae-432c-af2b-0202bcd22431@kernel.org>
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

On Fri, 11 Dec 2026 10:35:26 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 11-Dec-26 0:01, David Lechner (TI) wrote:
> > Leave the MUX field at 0 when reading the temperature sensor.
> > 
> > The MUX field was set from the scan index, which is 8 for the temperature
> > channel and does not fit in the 3-bit field. FIELD_PREP() masked it to 0,
> > so the chip got a valid value, but only by accident. TS_MODE selects the
> > temperature sensor instead of the input mux, so set one or the other in a
> > helper shared by single-shot and buffered reads.
> > 
> > Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
> > ---  
> 
> LGTM.
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 
Applied to the testing branch of iio.git.

Thanks,

Jonathan

