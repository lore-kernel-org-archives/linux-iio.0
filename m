Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804975;
	b=06Nq4GZ8mLtsoHsTd4h4g+bumRSOn2hp1ca89wcdosnVqVTL1NPG/OfVOcrl/2NODoXu
	 4dhNeTI2nTyriaoWI649XOgoAkoE9ELswhYv+qTi6FZfhru+znvoqNqHRKitBU464SrzM
	 wOo6/loMNUZyeYtHrM+NeCgMjAM2cGZBBOyFmxEYSaKOURdp5/Yb/A8gNV9zSQMQzANrL
	 JDJAs8Jma7gFFdi4CGtMbjoGQNwYnt5qrlWBueRpCU+v9RzxJ6kzlwW8uoA1vzOqk6cb3
	 yI/Ol83rn7KFJYCN3kHC7FefehPQRtYekxHrqECEFdYfLlNWURnVa96hQwh7GIyXxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804975;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TufbRIUDSYMAlPT/ToOayBgdIEmjtUPtu2YGDlARgkg=;
	b=hIfIbRcWDT+cdQeFxHnpM5bw5WMhpFYAkj7iVv9mXi35n4kRXacBn86U0LtXZi4RduXZ
	 3QyTUmZkHS6yl/Y+IXGu5lFBoMXZWUX5kSHGrikenVEPczfShyfDBdcJkqYd9xqnfGVUm
	 k4Y1v1CrM5ts1RnfOaMO0jaCdO4VVQLgFwaA9D9sUJrBIdyUAzTZa9T6gE//8SPkJedYr
	 xXInKBW3f4WGyJgNlQr48r2uB9UR0dYRR52JHrVgZcrRLD2Qf/Yu6hjhQLsG/TgrgJ51Y
	 edOeTvRONP/j4SBzDm6urxGe2F9z/9yFttcN/ZC9/7lwpiDOf3Kg2UH3x2KQPnlvtwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+rr8kgG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86653606A31F;
	Fri,  1 Jan 2027 12:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+rr8kgG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371EB1F000CA;
	Fri,  1 Jan 2027 12:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798804975;
	bh=TufbRIUDSYMAlPT/ToOayBgdIEmjtUPtu2YGDlARgkg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=V+rr8kgGbwlNPiGtUOzbJsc97VDx5Rg+xH0HHiguql0zEZlSrdFxmxQnXfE3lozAQ
	 2eLVyVYH6OGKqg7WAEtxIc21if8lAxFftnhkvM64edLATTcFkLBz3qHBNsRnNA+zg+
	 PfIDQY6d2sNN2jO0UM3ykYA/Laem4ftQr66nSaOtdz3GcxvkLraf9GKgoevggvFUN4
	 zb8YvTzwZd05km4khoJWFIzlXyTj/KeYB35qgoP4MPIPAyxvg8SCrrjs3DoKGwTIVs
	 pSWc5+Vd+uNuNV3iuLpAzOWuxf6RJAhnUaGEzBY03KV232eelcsp2MCKjSGKCk4WuU
	 R//1dg+zTrkpw==
Date: Fri, 1 Jan 2027 12:02:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Gabriel Rondon <grondon@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Maxwell Doose
 <m32285159@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime
 suspend and resume
Message-ID: <20270101120246.4982a2f0@jic23-hlaptop>
In-Reply-To: <20261231194511.41994-1-grondon@gmail.com>
References: <20261231160655.52ae9b40@jic23-hlaptop>
	<20261231194511.41994-1-grondon@gmail.com>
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

On Thu, 31 Dec 2026 16:45:11 -0300
Gabriel Rondon <grondon@gmail.com> wrote:

> On Thu, 31 Dec 2026 16:06:55 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
> 
> > > What condition actually requires the locking that is in here?  
> >
> > If there is a condition that needs it can we resolve the problem by flipping order
> > of runtime pm and the lock acquisition?  
> 
> The lock is needed because some paths change the operating mode without
> holding a runtime PM reference:
> 
> - kmx61_set_power_state() sets the mode before taking the reference
> - on disable, kmx61_write_event_config() and
>   kmx61_data_rdy_trigger_set_state() drop the reference before
>   reprogramming the interrupt
> - kmx61_write_raw() takes no reference when changing the ODR or the scale

So that one is interesting.  I think that is fine left as is.  Can only
hit the deadlock if they are in the wrong order, not if one of the two
'locks' is not taken.

> 
> They all read, modify and write KMX61_REG_STBY, so a runtime suspend in
> the middle can be undone.
> 
> If they hold a reference while doing that, runtime_suspend() no longer
> needs the lock. runtime_resume() already runs without taking it. I'll do
> that in v2 and drop the trylock.
> 
> Gabriel

