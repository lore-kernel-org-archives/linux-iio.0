Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915742;
	b=4FtYYu6obXqA7oNAC0b9h/PoRBT6ICCLH+Vvjbj7NjSjqA1fhV1SHps7hBY8rlm9B37h
	 PKGjNkxfIb7E1H7NrPftPuThhsSOnMIY60XeBtNh6WTJFm3oIe9ho1K6Lkk6XQwaWJluQ
	 oHZy4QCHCe70JgUqiWyXhTKYvowFLdMgPOjXE2fervnjix79gF5Foo2Y4UEjEaxV5uzRO
	 X1tI9vTrlAiqTy+hcEChwXBkOwki/7oHz5a2hqIyQoyL/iKMsTagUmn/Y90YUMU9okwTV
	 8Y++L6n7aPYEIX8KUIwKJSnvWFIr6VQ+vyMxR5lmi7FIslEUAj4Kis1Li4q3QqriS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915742;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fdlsi3Nx1MaWkKJkzvO1FCIMuzqtwmuHHHsJ37SCt8Q=;
	b=q8CC7sulXKIWcBsYKPGo5wYKAJ/sJYRx7U0kmCqccBZniLGOe2+/kuoZO27/sV6XMzYY
	 MBgUC9PRaeUzXziyV7HwHSoMGaNcNiUpEjrGWoIiRpMQ16YQBX79QKdhuVSTN3U0dHgyA
	 V08Rj/5Y8Q4HNJMNT29dO9x67G2CmHvLDow+vbTWU/AxfViRmdBxrCgqHCckTyj2xfdrw
	 QscqVaIPKwMinuQ0BTs4T/kl2qowNfu9RKBesuXulhA8P8bJmx9tyRBoEwBJVLjdLwzBl
	 KKS2Ueq4pFQg4gZqSYrP/nb/UJawJfE9DxUQHF9ViAsC/yPBWCikzfO0DDIhqeEOGqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dByh7OpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2FF606A31C;
	Sun, 29 Nov 2026 01:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dByh7OpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB1C1F000C1;
	Sun, 29 Nov 2026 01:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795915742;
	bh=Fdlsi3Nx1MaWkKJkzvO1FCIMuzqtwmuHHHsJ37SCt8Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dByh7OpXVdkHctdvrdZOn5d5M4Kj8LHwvlI43Za6C6muV+ia2pckj910R2FUpw0cG
	 w8CqR6S6WVdt9+I70E2Z1012io1kHJJ34wE6/mczDHQCVmpFGC5u+lDdFW2LIszmw6
	 uPoeX+0kpQvl+zPEvO7HCSurwR6DWDzzOQtTwc7QOHskXhWJw1JfzRK+3k7wzEfHUx
	 A8nxwfhFhWXF/X4vLlLarqpotpyLUKB4xihOnbfOVcEYrXNAoCDqN3hayOp5uBIJDR
	 CITT4pbR8Tz4HVc/Z+3Xg5gl0b00fdCgyLCKlQ7zIC7gRGSoCdK5QhjeeIMbxLAqKW
	 llKmdQjFocRsg==
Date: Sun, 29 Nov 2026 01:28:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joe LeVeque <joe.l@reflexrobotics.com>
Cc: jean-baptiste.maneyrol@tdk.com, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: imu: inv_icm42600: keep the temperature sensor
 always on
Message-ID: <20261129012854.7463888f@jic23-hlaptop>
In-Reply-To: <20261120020850.24318-1-joe.l@reflexrobotics.com>
References: <20261120020850.24318-1-joe.l@reflexrobotics.com>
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

On Thu, 19 Nov 2026 18:08:48 -0800
Joe LeVeque <joe.l@reflexrobotics.com> wrote:

> On an ICM-42688-P, the gyro shows a large, stable offset at rest (about
> 8 to 23 dps) whenever the driver has the temperature sensor disabled
> (PWR_MGMT0.TEMP_DIS): without it, gyro data is not temperature
> compensated internally. As discussed with Jean-Baptiste and Jonathan,
> this series keeps the temperature sensor always on and removes the
> driver's temperature enable/disable handling; temperature reporting in
> the FIFO stays switchable.

Looking for a review from Jean-Baptiste on this one.

Thanks,

Jonathan
