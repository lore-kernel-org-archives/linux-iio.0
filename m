Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604097;
	b=Evce3TaWTL9XiR46HtsK2Up6HIyeXj6L6tPA2sw0HwFRsZ9Jtvvgq+n4VkNWHE0Kb9Qr
	 qMmFziKwpkO6x7diKSilXpWPYsFN2AqeUhlkfrd8+Kz9V3bJ43csPUxzAgms4g9fxrsXX
	 0LNEVxcZqnyF8rmaR3Ii5noea54GqyLaQrfN2n6AnVLq21qj2gIbfhLpsOJvH4PSlR9Bz
	 pvZRyZVTG5KKlFoY1eE2VuIDLUVMVbOEScR/yCwbuW3cYuJcVwjY9MnQCtM2eEq0PmE7i
	 rFv9xZiv74YeteeoPwcyfmkqAnxmzv0NLE63K3gWMidFjrFH3Bxy8U00T73EMCZAxAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604097;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/P44a4O3s4Kchhode7vCJJB/yreFgNgQL59M7ra4gRM=;
	b=Le464t/H1ESoJPFzXcVmvBIrx31U9Bt9Xt4TYPgzL1rnF+V7fMrASaMWhHE0BUc6cuLL
	 4bBfU3/hr/rxeN1IVPbIQyrFRyakq/upWvv8/1nFPtIVnra5jtTrVl6tk76OoHMEZozaZ
	 QAPlJOmB6KW1d//btktQeM9dXaQa9PEmuWZSHDV8o9IeDVeKIXzq27Z2P1iUXBfOK96oQ
	 ufjuhgaGEFvRk7tK8L1ECTU7P2eotQOCnYOpTu387V1mDREvhMHEZq92txS/tBEQKu7LK
	 Sq/ydIXFABt7wf2vLK8f3x3bTEkQNkC8UBaKAM+UnDw69oRKr75yUOTuFf4s5Say+HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR0cSyw4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43C8606A31F;
	Mon,  7 Dec 2026 00:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR0cSyw4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3D21F00936;
	Mon,  7 Dec 2026 00:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604097;
	bh=/P44a4O3s4Kchhode7vCJJB/yreFgNgQL59M7ra4gRM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lR0cSyw49Svjv5q2LL/BVN6qR1sYNZ4+Uf8eALAqY8axHHGNyKKx9qZszw2gS8ZKP
	 hfkil+sTR/E5KCNOYv+p00UL9u8dmVWvg75hYaQaUfIFCpfRx5TYAcX+J9IjkOUGrk
	 9wKhyeH2dEETdRmOsWzjtksek8DcEHhmisGQ7BDc7ECfzKC4xR7iTY7NPXCWQ5JEU/
	 ATTeIkL4w2rXT4IaURrzDYLjVFsVbQYQStA6ZwhiD7AEQ0dTrX1ApXtMEvLbOx/Prj
	 7+WerbR/OyJK68BQdUA0MhJnt3U1RC/p95+V1rYQNdM4t7DHFt72ehdcMMolUJK7Iy
	 OfyumvY+dXCTA==
Date: Mon, 7 Dec 2026 00:41:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joe LeVeque <joe.l@reflexrobotics.com>
Cc: jean-baptiste.maneyrol@tdk.com, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: imu: inv_icm42600: keep the temperature sensor
 always on
Message-ID: <20261207004132.3f3c40f3@jic23-hlaptop>
In-Reply-To: <20261129012854.7463888f@jic23-hlaptop>
References: <20261120020850.24318-1-joe.l@reflexrobotics.com>
	<20261129012854.7463888f@jic23-hlaptop>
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

On Sun, 29 Nov 2026 01:28:54 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Thu, 19 Nov 2026 18:08:48 -0800
> Joe LeVeque <joe.l@reflexrobotics.com> wrote:
> 
> > On an ICM-42688-P, the gyro shows a large, stable offset at rest (about
> > 8 to 23 dps) whenever the driver has the temperature sensor disabled
> > (PWR_MGMT0.TEMP_DIS): without it, gyro data is not temperature
> > compensated internally. As discussed with Jean-Baptiste and Jonathan,
> > this series keeps the temperature sensor always on and removes the
> > driver's temperature enable/disable handling; temperature reporting in
> > the FIFO stays switchable.  
> 
> Looking for a review from Jean-Baptiste on this one.

I've queued this up for the next merge window.

Still time for more review if Jean-Baptiste or anyone else has time.

thanks,

Jonathan

> 
> Thanks,
> 
> Jonathan
> 

