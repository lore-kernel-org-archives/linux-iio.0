Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795895499;
	b=qubn5v27MbxpHa8/5YY+GFfbsx7W4UEABJ6kw6MkaEpsMHfDl0zvLh+IhHSmbsGG4zYj
	 ECzYFylOR70M2AplwH8JR/A89SgsaVadB+TcmIFNU6wBmta7Kut2Uw82x5XocWd6F8MM+
	 mWVm+gzwqtGSQ+nFlylEUBYKaYzhLxV2NbDcaR7deWdHzhBuAJp95QSZjr6remlee9A19
	 Zbqzf6nMJgiv/exmgO6h+xcjE6qu5x7AUITPV0NNLsuwcQOMZJvonVmHk0rOjlR7C6Stc
	 hF3YdzU6rOk8S5HC2WpwGS/C1HQm0xVJuTDDuTrpk4fBd/x6wuT2xvCuT0ETlQx9/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895499;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+xS9pWELa9aFv2aoO/ge3QZuUmE/8wT+2Z/4KtwK9RY=;
	b=GIG4vNCU8X1YOVypZG8vjGSiTgi09EdPsmXUUufkIwJnUXtTSUYuYhhqM1AEEFA1PNY2
	 izmLwtiq8tK/6vrK1HbEbWpYmRMwa1OKOwIcLJk7xmbI9n/ueZvcUL4rjAXniPsWhIJlX
	 PBTEKFBrnOaNu9irH3gkYWzoEefTPky/yvyoDInQcSKIqLA87l2YcMsR/x2SBRkk/MbNr
	 YoheM1BWuhWpt1Gw24LASwrkJ+amrrH7jycXX005VePx+eXJd/lLiw5wrwRRX9OUG3447
	 A5EIGiwpI9m3X8wmSfkCoUaa0vkMJ1uN2MaGxHESXmJRG43jO3ynqrDF+fKk7tW4gZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/6clI27";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5EE606A31C;
	Sat, 28 Nov 2026 19:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/6clI27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00AD1F00893;
	Sat, 28 Nov 2026 19:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795895498;
	bh=+xS9pWELa9aFv2aoO/ge3QZuUmE/8wT+2Z/4KtwK9RY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=H/6clI27xwpRFJeYDgDlsYLLSZyUlvJSScSMpETDgxgc2p0CYxQvZ+Mfyls6SrLgQ
	 9q5R99aMlJdhUv8gr3C+zD23flfUgKE7hrVj1VjBVBKsR28cPi4qzTrisuo2AGZBZn
	 9x2By8fhArFbgRODn960Kpg/LR8TIwRrXOdt+Jnqr7H3wwVTFkm0nnNSlc+HfLa/dh
	 fl6IoOzNu5Uf6JHk2Ka5ZQ9Z4adNlKq0o9lmCMGY5kiy6bo1knDB+72yfyM3BcMw2U
	 eTXesm/2NLF4RzIVV20m+OZk2RBY4rk7mYHjYk30KQStW3vTIBfgofmjU0RA09YtqB
	 vzq8l0p7kTT3g==
Date: Sat, 28 Nov 2026 19:51:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maximo Manriquez Lizarraga via B4 Relay
 <devnull+DelaySystem.tubot.lat@kernel.org>
Cc: DelaySystem@tubot.lat, Michael.Hennerich@analog.com,
 gregkh@linuxfoundation.org, andy@kernel.org, nuno.sa@analog.com,
 dlechner@baylibre.com, linux@analog.com, linux-staging@lists.linux.dev,
 linux-iio@vger.kernel.org, crofts@kernel.org, linux-kernel@vger.kernel.org,
 krzk@kernel.org
Subject: Re: [PATCH v5] staging: iio: adc: ad7816: use dev_err_probe() for
 GPIO lookups
Message-ID: <20261128195132.69401376@jic23-hlaptop>
In-Reply-To: <20261124-batch1-s3-warn-v5-1-badf90d5defe@tubot.lat>
References: <20261124-batch1-s3-warn-v5-1-badf90d5defe@tubot.lat>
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

On Tue, 24 Nov 2026 10:28:24 -0800
Maximo Manriquez Lizarraga via B4 Relay <devnull+DelaySystem.tubot.lat@kernel.org> wrote:

> From: Maximo Manriquez Lizarraga <DelaySystem@tubot.lat>
> 
> GPIO lookups can return -EPROBE_DEFER.  Convert the rdwr, convert,
> and busy GPIO lookup failures in ad7816_probe() to dev_err_probe(),
> which suppresses the error message on deferral and records the deferral
> reason.
> 
> No functional change other than defer handling.
> 
> Signed-off-by: Maximo Manriquez Lizarraga <DelaySystem@tubot.lat>
Driver has been removed. :(

Please always check the list for other patches affecting the driver
you are working on!

Jonathan
