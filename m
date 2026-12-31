Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737137;
	b=h7rR3j3BpPB3jUu1HT7t/lYNwkk+5UDz7NeEgY051FNQx8pvF19gN6kAYZIUMobukWE2
	 NgyPvHMCmlDZ0SPspM4yt13+E50NlYe85AXsAz8UUEbdZ02AFA6h87fAgH2XVmEpYnPNG
	 pOLjhFayMDwkGC2OhZaNWMp9FFBXpqXqAcnthtNHGx8SiI37WVsHvmWCKNhsbF9TtCjI0
	 eb0qL5fAbSw/ds7HfcvJfrjCwQ97WtqMSnfiy6Lb5ugkac/R/sk+AWqvk1EOl12YqvTC+
	 jxWq86axTIRluUOnJw9S8bgpL97NgtBLMZYkM3gzr+seSmRpIYSI2pXMrIMJKqKFTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737137;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ENU6baqxFT5DgcIHz7zfQgP+wVSgPCibHx6NPWbtjnI=;
	b=R+kUAyuIIfAyPj50N9Kf+yMt+DWu9heKrF2BrP/RQBwYBVBH0tJF6Qeet7E3GWC2sT8h
	 SPJ5vMcHzQ3Wq7UXiSat+fOYbwPNyzZZsGzgd9Ypti/GbpitM8SltZsLZivPxy/beAbBj
	 8KlPmwU8WSteFwILiUBBOrsoi9ioHJYcbv+yRj9KR6/riErVKGFp84LuOrW32l6+1v8mX
	 iSe0JsNdCynnSZFYnfdfp09nC4UaDmrVvfmAlWMRrsWSUUaA33x2mVd4DTvUJWXLl+HUG
	 V5EECn9scZytV6OjDrpIwUcH/Sv6GATqj89vbD2GyviDMpEqiGBmxDTX32rpSKLCWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8bSEjzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC95606A31F;
	Thu, 31 Dec 2026 17:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8bSEjzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3581F000CA;
	Thu, 31 Dec 2026 17:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737137;
	bh=ENU6baqxFT5DgcIHz7zfQgP+wVSgPCibHx6NPWbtjnI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O8bSEjzJNHZ4vkCryiXtrF5Mm7RwfFWayn168fW75yIZ8CQFCSWhyf3rNjyv9JE6I
	 RhsTEwO8z4FvOxiRm3DLUuwfUhDs2tGdVhpIMkLpg+Wen7RPdAOX5YLJ6bBClKM/DP
	 xeVXtUrldyWyiCSXko7tBxdShNKU4Hmu5ddD/mVI5OIcN0USbYeD3LrtM7Ljwms3uP
	 +3S8hVYNlKOAnX2jBTyAJnp81Fdp49ZXncWScKm+NxtDnEjJ6m3CyjdEOsgp5CwnI4
	 puDPK7SKTcdrF+i0J29qBxF3op4ZlCjIrib9wPMlDYVjj/atty1YjBHaru5CYi21yO
	 Cn8EVGLzwRuNw==
Date: Thu, 31 Dec 2026 17:12:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/12] iio: accel: bmi088: add data-ready trigger
 support
Message-ID: <20261231171206.4b5809aa@jic23-hlaptop>
In-Reply-To: <20261231170136.662abe0a@jic23-hlaptop>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
	<20261230082334.1664618-5-jerrysteve1101@gmail.com>
	<20261231170136.662abe0a@jic23-hlaptop>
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

On Thu, 31 Dec 2026 17:01:36 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 30 Dec 2026 16:23:25 +0800
> Jun Yan <jerrysteve1101@gmail.com> wrote:
> 
> > The BMI088 accelerometer driver only supported direct sysfs reads,
> > which prevents using the sensor with a triggered IIO buffer.  Add a
> > data-ready trigger and a triggered buffer so samples can be captured at
> > the sensor output data rate.
> > 
> > The data-ready interrupt is mapped to INT1 and the pin is configured as
> > an active-high push-pull output.
> > 
> > Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>  
> Hi Jun,
> 
> This is looking like fairly dated code. Are you working against an old
> tree and forward porting to upstream?  Please check you are following
> latest upstream conventions and interfaces.

Sashiko had a lot of feedback btw. Please take a look:
https://sashiko.dev/#/patchset/20261230082334.1664618-1-jerrysteve1101%40gmail.com

Also, it seems that this might be a candidate for using an immutable trigger
as it only supports working with it's own trigger.  See the series on list.

https://patchwork.kernel.org/project/linux-iio/patch/20261130-messing-immutable3323-v1-1-f44aa3082603@oss.qualcomm.com/

I'd love someone to review and test that so great if you can!
Jonathan
