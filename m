Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631938;
	b=C9q0voV4m+08MbThx349/KYXqPipcoJZozOEUxioG0GmNsl2IJe2gpeVW0Um+3IERWcq
	 omXn0LggAZ1JGbxBaGAMut8Sn8PlnmE/IR3Q4k8rL23wpDIwssPaTI/ALcSF+UNHUb3kn
	 aZB2Y3GPm+nak+EifIpFTLRalHDVDZVlrBVizDO77BD9JzbqFHt12xJHzOpmZDklBjUBn
	 Wv+jszeKHnESl0BlBIQfaRpiKp06riLDWWnCo1eleRheTRNzMHnqCaTax/9zOi8tTiJa2
	 e/N4QdzLZ8gf0GvhVBWVoi5mXNa6kz4L5olCosxAe5fg6a723eIo03zg03NOXuooVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631938;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=E5MteG+oXSspqvTPhCehCKYGqzoPVOr7Gbvn3RRWAb8=;
	b=tE0xIMVSJCpXCIQDUPPrQxgVcVpcq4wVnYbU/UlLSxq6cFbdFMD+naZJvZW7Q5d6dVbJ
	 7MevQkRYuAO3mW8lajJ5yZmG+vObKIAS/HPWtUFln9syHkSkj16sui3Wz8I2pxKCxK3s5
	 huUDz+Sr4W7XpLUt4S1zGtBV80oJaGjsTVxc3Rc6yjRROrHsqWgQzh72Vx6dkbgQHt2oW
	 tu37vzFWxc4zKcwnnerE/x+SN/DVB1lsn9SlEtUEwe9ZX6Jpjhcl+5KDH49icxxUqV8e2
	 149DsvLOJyh54su2jBvAkSW/Y69yCGdLbp1LkW40m++TyLC0cRUpfZsQ8P9Y4NKsc5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RaPBRAW+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D99D606A31F;
	Wed, 30 Dec 2026 11:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RaPBRAW+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7431F000D9;
	Wed, 30 Dec 2026 11:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631937;
	bh=E5MteG+oXSspqvTPhCehCKYGqzoPVOr7Gbvn3RRWAb8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RaPBRAW+sNzFb4Ga7+RbR8YMehjNeuiutvuBcrQ3PRlrvyT8e/SgK4A//550wPyDN
	 62G9OAHAeNBJc+3OnKy1sdFY8yiqg9Ez319ZLRD32Jrlol4C9OtqeWq2koq5L0DjIJ
	 m4YLJFv+9xvLF4OwolGOG1n1XFgFO+16UTPmMJ+zSh5c9mQd9sUoQeR8pwlAmBh8SC
	 nU9k2WUp3lhy5PTp8fahB74Kg1+r7XuSC5KfHSMitvPfDN5RFYaXGq7fG0EnAJIQFj
	 uWex/ILZahTipdA7Y/kXoF7kEvA1ln1YfrjkD79H45FmW8IvLelYrfw04yCs8gnUQu
	 O5aWw0IwW/bOQ==
Date: Wed, 30 Dec 2026 11:58:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, Petre Rodan <petre.rodan@subdimension.ro>,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data
 fails
Message-ID: <20261230115848.576ea8b3@jic23-hlaptop>
In-Reply-To: <20261217134328.119839-1-vineet789thakran@gmail.com>
References: <20261213104937.232440-1-vineet789thakran@gmail.com>
	<20261214015234.31a429e0@jic23-hlaptop>
	<20261217134328.119839-1-vineet789thakran@gmail.com>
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

On Thu, 17 Dec 2026 13:43:28 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> On Mon, Dec 14, 2026 at 01:52:34AM +0000, Jonathan Cameron wrote:
> > Some recent discussion (look for a thread with Matti and I)
> > There are advantages to returning IRQ_NONE.
> > We were also discussing more about when iio_trigger_notify_done
> > should be called (the case here falls into that discussion).
> >
> > So I 'almost' agree with your fix, but not completely.  
> 
> Thanks, I have read the bm1390 thread.
> 
> Would it work for you if v2 keeps IRQ_NONE for a failed read and only
> adds the missing notify?
> 
> 	if (ret < 0) {
> 		iio_trigger_notify_done(indio_dev->trig);
> 		return IRQ_NONE;
> 	}

Yes. I think that is where we are going for all similar cases.

> 
> The handler would then run again on the next trigger, so a single bus
> error no longer stops the capture. If the reads keep failing, the
> spurious interrupt detection gets to see every IRQ_NONE. Today it sees
> only the first one, because the handler is not called again after that.
> 
> Or would you prefer to leave this driver alone until your rework moves
> iio_trigger_notify_done() into the core?
This would need to go first anyway because that large rework is not
suitable for backporting to stable.

Jonathan

> 
> Thanks,
> Vineet

