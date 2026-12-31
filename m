Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733224;
	b=ZkOfk3YS5AEQ4Uw578Kz8hb32yaJ9hM1WuwdzGoyzw5esdclqo0cknQjB9QkMHx5uPxK
	 P/hA9MN+Ci1OOvO+9yLqUHT3XpA3kaxzod/1Ul8zkAui+7Ew6Fx8o5I+t3Ntew4m6wiwM
	 rYWOIyMSpcc0h6DGZXgtBapCLyKLcWOW/CbCmM6UtINuxH+kRCdjYhFl1tZdt3LgITOvU
	 iQ0ZZeHM/KOLh0tN+SFXrPbLbAClSkBAVpiL8wtBs8f2Zxy5KC0EMqhJ9eTZPNovC3DiA
	 p1mN1wehntpKdwm80dEJrp3pbMphDEqvwPwhQorLCYpBLRsGA8BvifAEgOIc5WtRCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733224;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=De4rhDF8VxR6ZcERkaLEKBkAmQJ7OqCqm7HeJOAKvLo=;
	b=GvxJvjhaRB2/NT5+SZ3rW7ORej8eHi3rAur316/Qv5p9siCqbrklCvFgMvynintP2XsO
	 UlzPWKoW0+pHuDTiHqhW5u3QPfnaeMJR13MzRjhyRShjZWA29ksbla2Tuqc763bgTjsL/
	 AhXgrgnOG9RcpTO0nGkDjcxOOhQTkDbAkfuKoOcJrV7cVy58JLCXJsbp0OY75secuUvEq
	 A048OMddrHA+MTmtsgJOPJFB7bszUz0FbWYK3TxWN6ZR6o77OE8t1kLBYXUJgpRk5G0dB
	 a881zZh5Cb0HoTUUjY5RU63PEqGa7OhVmVPXBk3IOQtY6nhAgmdqyc1/dvdHhg6KarQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h10fdSm0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED08606A31F;
	Thu, 31 Dec 2026 16:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h10fdSm0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4A11F000C4;
	Thu, 31 Dec 2026 16:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733224;
	bh=De4rhDF8VxR6ZcERkaLEKBkAmQJ7OqCqm7HeJOAKvLo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h10fdSm0VBD+TdZYObxjkQoJ/AfAjy6irKlrr8sjU7q30bnwwPoWLMPuCHgv89mkd
	 RmYdF3uMGVdABRzl1IhMasC2Pna7rnkTgBOM0Wyrq8KpYsLMzbCTYmYUkUrBJElEKV
	 p5RnPtYiEsznNezULW0gepUMpHBN5zjrYu1CheIi2v7km8LndR2T5yy03SFmcnUjdM
	 N+GAUjKZozM2gR/6QiIBCYn/HvzAqC2m4/9KgVK0fVL3GCVpN5F+hWvnmDcU5nWu4r
	 LL/j+QeqQPWyD8NWseKN/iSGV1SNC1J6oiO1+93IwhTT2Vui1rQB4R6xcT2xE7XT/a
	 amWne9HQA5fbg==
Date: Thu, 31 Dec 2026 16:06:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Gabriel Rondon <grondon@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Maxwell Doose
 <m32285159@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime
 suspend and resume
Message-ID: <20261231160655.52ae9b40@jic23-hlaptop>
In-Reply-To: <20261231160439.3340f5ec@jic23-hlaptop>
References: <20261230094856.66025-1-grondon@gmail.com>
	<20261230094856.66025-2-grondon@gmail.com>
	<20261231160439.3340f5ec@jic23-hlaptop>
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

On Thu, 31 Dec 2026 16:04:39 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 30 Dec 2026 06:48:54 -0300
> Gabriel Rondon <grondon@gmail.com> wrote:
> 
> > kmx61_set_power_state() is called with data->lock held, and resumes the
> > device with pm_runtime_resume_and_get(). If an autosuspend has already
> > started by then, the runtime PM core waits for it to finish, but
> > kmx61_runtime_suspend() itself waits for data->lock, so neither makes
> > progress. Everything that needs the lock after that hangs as well.
> > 
> > The window is widest when reading one sensor while the other is still
> > powered, as kmx61_set_power_state() then writes the operating mode over
> > I2C before taking the runtime PM reference.
> > 
> > Do not wait for the lock in the runtime suspend callback. If it is taken,
> > return -EBUSY and update the last busy time, so that the runtime PM core
> > schedules another autosuspend.
> > 
> > Fixes: aff8609addd0 ("iio: imu: kmx61: Add PM runtime support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Gabriel Rondon <grondon@gmail.com>
> > ---
> >  drivers/iio/imu/kmx61.c | 15 +++++++++++++--
> >  1 file changed, 13 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
> > index b181484..f7e44a9 100644
> > --- a/drivers/iio/imu/kmx61.c
> > +++ b/drivers/iio/imu/kmx61.c
> > @@ -1454,10 +1454,21 @@ static int kmx61_resume(struct device *dev)
> >  static int kmx61_runtime_suspend(struct device *dev)
> >  {
> >  	struct kmx61_data *data = i2c_get_clientdata(to_i2c_client(dev));
> > +	int ret;
> >  
> > -	guard(mutex)(&data->lock);
> > +	/*
> > +	 * The lock is held across pm_runtime_resume_and_get(), which waits for
> > +	 * a suspend in progress to finish, so do not wait for the lock here.
> > +	 */
> > +	if (!mutex_trylock(&data->lock)) {  
> 
> Try lock is not a good solution. Sashiko points out one reason why:
> https://sashiko.dev/#/patchset/20261230094856.66025-1-grondon%40gmail.com
> 
> I'd look instead at whether the lock should be held at all in the runtime_suspend / runtime_resume()
> In general I'd not expect those to be able to race with anything else.
> 
> What condition actually requires the locking that is in here?

If there is a condition that needs it can we resolve the problem by flipping order
of runtime pm and the lock acquisition? 
> 
> 
> > +		pm_runtime_mark_last_busy(dev);
> > +		return -EBUSY;
> > +	}
> > +
> > +	ret = kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
> > +	mutex_unlock(&data->lock);
> >  
> > -	return kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
> > +	return ret;
> >  }
> >  
> >  static int kmx61_runtime_resume(struct device *dev)  
> 
> 

