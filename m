Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425374;
	b=3qdGb1r+DGzE7YeBBVGmoJEp0mJa/V7j7ATiVF8z+r5sgFlYe4LMHhxGiXd/kSTQ4EY+
	 NI75o98Sg21r9ksnseQNxLqmbY1FULHie4MF42l89VAH7oF6Xml6wCeIEqMn3iin4g9yP
	 ZhIp7Gx9G14wnOauPtkcYOAbERMf30Y1V7tlBKmNbpQ6FQRp7E8aA3C1QlmBGhshobwJv
	 C0LuQ2dMV22m9QeIHgxXfX3jOtuTJUdAaDX9RueOoGoJiJQ935tV282ecar7/cpi5Fgia
	 MlFStdkAhk1ZVbWt5hhvNxU103OTJca9ltluB9CTroXWc6nc1M2r/M5n8EqlXMPi89A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425374;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k9LskXDWZL9WvB7OXLkzel9rmCeWyLrXIlh4KhbsO8I=;
	b=UeUvByXuA2Y8PRN7Q9UNGbe8XPQ1eQ3e9urHctP14cU1qsFdk556V8o5fYLhWlou5xRn
	 GsMoolIEl7IrpyAV5YB1PdPiy9lcHJmbQMRfGBCdMIrGCUbI5ZXmzmW/wJJ0cVa3HQweO
	 Ep0kNdts0IWHcMrrYNbN2r9q+FUk6eGT74k6Ry7fmEFeadqcRl7VFhn4iwOYRV0mYP1RA
	 sXy4OqKQLPNBc74bzZOTTgQFA5lXL0NoqNHKFNPdWDArUOHsw3ch+Cnw8OpcIwLDGJLlZ
	 0rP4N5z4DEQvungXic/zMujJdIMgGdAw3SaGj/lE+M/+oGLejHgjTb79VDnc1EzP0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8OURk9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5C3606A33E;
	Fri,  4 Dec 2026 23:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8OURk9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591C31F00936;
	Fri,  4 Dec 2026 23:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796425374;
	bh=k9LskXDWZL9WvB7OXLkzel9rmCeWyLrXIlh4KhbsO8I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=C8OURk9ZIy1x4eb0Sbl+TETEN9OCuV8ZSlRfG9QE3L5Xun99RVNNho3RT/hXwc5fw
	 cDDiYh03NmeUGt52UO1V5dWWSkA7egRsLZ2p/+/ceq3XzU7Ny/eF2W5miDmzcqttQh
	 Nl8VNO/xIt9+GYU6TkEaDPyp5rX1uqrkdCW8S1I5bORxj/FGBkW9zp2KyQ1m20ZWyM
	 3HzbO63U6uN6MOiixFqNWzICk/Vctv15Fi6UKqyozgq6vP4rcyp2ds2/qpn729wJvP
	 logF7hyDCJox7RYfKYNc6Qa93CRKFoiJkV5WIMwjSgHBShJqQI3HsJIuGgi7KsZTqf
	 8nxlzzfPRVx4w==
Date: Fri, 4 Dec 2026 23:02:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 Frank.li@nxp.com, andriy.shevchenko@intel.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/4] iio: magnetometer: mmc5633: Binding, supply and
 mount matrix
Message-ID: <20261204230248.4a15e7aa@jic23-hlaptop>
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

On Thu,  3 Dec 2026 17:56:50 +0100
Gerard Marull-Paretas <gerard@teslabs.com> wrote:

> The MMC5603 and MMC5633 are listed in trivial-devices.yaml, but boards
> need to describe their supply and orientation. Patch 1 gives them a
> binding of their own. These bindings are also used by PebbleOS, which
> is where the need came from.
> 
> Patches 2 to 4 add the matching support to the driver. I have no board
> running Linux with these sensors, so they are only compile tested (W=1);
> feel free to take only patch 1 if you prefer.
> 
Applied to the testing branch of iio.git.

Thanks,

Jonathan
