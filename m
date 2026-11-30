Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082317;
	b=V4noybNJdUFJIRoZWQ6CVlfC7coy4aw1mIEYGYDAubPwkIJP/PFivRpJzC+aHuE4Z9u+
	 wROaeq9svXDL62FWm0OiYWIiycFXkQ9qX/+M5QzUKQvBXogfYsaiUNprmgXp5rRB0uI2c
	 k0Wr00b+qG3Hb8QIa61mI/e6Ndmnl+xbnenuQMKMfcJcXXc+/BxbUX4JgTJ5wqC7fV68m
	 ZGTtnFjcvM6FPueuKs6b5rfWz5cqmd9cGTJjwbONbulXRzD0Nd1Npwm4pJRDfp3UpY0w5
	 eZjTourbrEQy/gJGJZaEOGnFg9dPOmnQWbE70FfR5eeWAModu3iv8D+N/Ny7JKnsLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082317;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9EjjP+czVMMLID6RPMu50dgCvx/yhPYEOhjiJxNRCXE=;
	b=bBaRKAYfhwJGDru1PZ2Vfnu0+HcJ2pVetA8vq7HPtwoCEWSxCpe/9uXQf8sZTHxAIKDu
	 N1BXl8X8tgAmKRu5fI44D5RNQ+KDjS+qjZV1LvxQKYBXd+pSXYj/izSDFnMmc5BVzR6W4
	 2eKgq2LqOvAIcAVAwV+Yj/oD2lhKOIBZVNm4B9MA8EpX+TcYqeFkdNKsfTjt6rRw8mUfq
	 L+66boHHn6om4m9aMJSmxc3cH5m5hJwfEArjLlsD5dyIqVXTSnaAPre73noRrZ+tUTBtI
	 XWyppMkdV4V1gvDTdDLyKCFm/v0w45d0YMJ5lYN/wYKUqLLUIbZK50mCI20F8Nf1NTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHjBRNdO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A34F606A325
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 23:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHjBRNdO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8621F00896;
	Mon, 30 Nov 2026 23:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796082317;
	bh=9EjjP+czVMMLID6RPMu50dgCvx/yhPYEOhjiJxNRCXE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bHjBRNdO3oRLlgloOAmo/x/bLlPCf329E7SnPQljg174V77kNxUAqLto4zWn5ar9U
	 9a5X+8syyRslBJayEEd0tOSAYg4YsKUqJytnnhCJZrBpzIJhx1v3R3FF7lBApBmbDx
	 Ed0IUlpUt1h7qM55cyJQT4n4o+ocjEa44ayvEWqutYRTqU45Sjxmjaz66PAOkwmauG
	 vUJxqgkb2il2SncaigDQ8aOayhrg24dI+q1k3DF/SVH3nZvgu92xpo2g/3h2VTbtJa
	 EVKQQDotYHvpG/423dBEXM6mSLFnSsWr2jSMEdEpw7IRD49S+Get4/01sXvffhaQf5
	 nl1lkGQJuPsMQ==
Date: Mon, 30 Nov 2026 23:45:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Tomislav Denis
 <tomislav.denis@avl.com>, Matt Ranostay <mranostay@gmail.com>, Abhash Jha
 <abhashkumarjha123@gmail.com>, Petre Rodan <petre.rodan@subdimension.ro>,
 =?UTF-8?B?TcOlcnRlbg==?= Lindahl <martenli@axis.com>, Dan Murphy
 <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, Tomas Melin
 <tomas.melin@vaisala.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Lars-Peter Clausen <lars@metafoo.de>,
 Leonard Crestez <cdleonard@gmail.com>, Peter Meerwald-Stadler
 <pmeerw@pmeerw.net>, Neil Armstrong <neil.armstrong@linaro.org>, Dixit
 Parmar <dixitparmar19@gmail.com>, Stepan Ionichev <sozdayvek@gmail.com>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Joachim Eastwood
 <manabian@gmail.com>, Tiberiu Breana <tiberiu.a.breana@intel.com>, Maxwell
 Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, Alison
 Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>,
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org,
 linux@analog.com, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH 16/25] iio: pressure: rohm-bm1390: only return IRQ_NONE
 if data ready is not set
Message-ID: <20261130234510.35cb704c@jic23-hlaptop>
In-Reply-To: <6d2e75b8-2711-4144-911b-82a10751a08e@gmail.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
	<20261129-messing-fixes3323-v1-16-f01aa73aa628@oss.qualcomm.com>
	<6d2e75b8-2711-4144-911b-82a10751a08e@gmail.com>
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

On Mon, 30 Nov 2026 13:03:23 +0200
Matti Vaittinen <mazziesaccount@gmail.com> wrote:

> On 29/11/2026 23:06, Jonathan Cameron wrote:
> > From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> > 
> > bm1390_handle_trigger() returns false both when the status register
> > shows that data ready is not set and when reading the status or the
> > pressure fails. bm1390_trigger_handler() then always calls
> > iio_trigger_notify_done() but returns IRQ_RETVAL() of that result, so a
> > read error is reported as IRQ_NONE even though the trigger was handled
> > and notified.
> > 
> > Only return false from bm1390_handle_trigger() when data ready is not
> > set, treating read errors as handled,  
> 
> I don't like this because, if we have a permanent error on 
> bus/controller preventing the read, then the IRQ is not acked from the 
> sensor. This is specifically why the code returned IRQ_NONE if read failed.
> 
> With the IRQ_NONE, the "IRQ storm" resulting from un-acked IRQs will 
> trigger the 'safety mechanism' disabling the IRQ from the host side. On 
> single processor systems (which are admittably getting rare), this can 
> be the difference between completely unresponsive, not debuggable 
> device, and a device which hangs for a while, and then spits the 
> "disabling IRQx nobody cared" print which is a strong hint regarding 
> what's going on.

I fully agree with the argument for a general interrupt, but these
aren't real interrupts  - those are on the trigger side of the
trigger /pollfunc divide. This part should not be deciding if we have
an interrupt but should be acting on that interrupt. The trigger
side should figure out if there is one to handle. Blocking that
real interrupt is the ideal outcome of the spurious IRQ detection
code.

I understand that divide gets tricky in some devices where the act
of reading the status register is required prior to a read because
otherwise we don't get fresh data.

I'm not sure if that change is possible here or not.
 
The self triggered case looks simple as it's either side of a function
call.  For the case where we are using a different trigger I'm not sure
why we have the status check.  Is it required to get valid data, or
is it to try and ensure fresh data (which we don't guarantee at all
if using a random trigger).


> 
> > as was already the case for a
> > failed temperature read.  
> 
> I believe that reading the temperature does not have similar "acking" 
> functionality.
> 
> > In bm1390_trigger_handler() return IRQ_NONE
> > without notifying the trigger in that case, and otherwise notify it and
> > return IRQ_HANDLED.  
> 
> I have a feeling that notifying was needed, so that the IIO handler 
> propagates the next IRQ to the driver's handler - which can then (in 
> case of a failing to ACK again due to a read error), return another 
> IRQ_NONE. This is paramount for the above mentioned "safety IRQ 
> disabling" to take a place.

This is the tricky corner that I mention in reply to the cover letter.
I'm not sure if we should just always call iio_trigger_notify_done()
for this style of driver (one where it is expected to be called in
the interrupt handler).  We can't do that in general because
there are a few drivers where that action be delayed to an entirely
different place in the code.  A few series in my tree after this one
comes a patch that flags those less common cases and that allows us
to drop the need for explicit iio_trigger_notify_done() in vast majority
of drivers (with big knock on effects on code simplicity).

To me it does feel wrong to say we are done with a trigger when we haven't
done anything, but we do potentially end up wedged otherwise. Maybe
we can figure out a recovery path from that wedging but it is going
to be nasty code to handle an unlikely event.


> 
> It is entirely possible I don't see something, the trigger stuff is not 
> simple (to me). :) If so, please bear with me and explain.
> 

Entirely valid questions!  This was the bit of this series I least
liked. Ultimately we can separate IRQ_NONE from whether we call
iio_trigger_notify_done() but we do need consistency to enable
wider cleanup. 

> 
> > This is a case where the simple 'fix' may not be the ideal one.
> > The alternative would be to move the status check to the trigger
> > itself. Thus not trigger if the flag is not set.  That may have knock
> > on effects if that read must occur when other triggers are in use.
> > 
> > Cc: Matti Vaittinen <mazziesaccount@gmail.com>
> > Fixes: d07bf43d175a ("iio: pressure: rohm-bm1390: harden trigger handler against transient errors")
> > Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> > ---
> > LLM found during rework for a more significant series.
> > For that I need consistency of return value and whether
> > iio_trigger_notify_done() is called.  This corner case fell out of that
> > requirement.
> > ---
> >   drivers/iio/pressure/rohm-bm1390.c | 14 +++++++++-----
> >   1 file changed, 9 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/iio/pressure/rohm-bm1390.c b/drivers/iio/pressure/rohm-bm1390.c
> > index 7a6a16cffb66..6d4764b0b5f2 100644
> > --- a/drivers/iio/pressure/rohm-bm1390.c
> > +++ b/drivers/iio/pressure/rohm-bm1390.c
> > @@ -630,7 +630,10 @@ static bool bm1390_handle_trigger(struct iio_dev *idev)
> >   
> >   	/* DRDY is acked by reading status reg */
> >   	ret = regmap_read(data->regmap, BM1390_REG_STATUS, &status);
> > -	if (ret || !status)
> > +	if (ret)
> > +		return true;
> > +
> > +	if (!status)
> >   		return false;
> >   
> >   	dev_dbg(data->dev, "DRDY trig status 0x%x\n", status);
> > @@ -639,7 +642,7 @@ static bool bm1390_handle_trigger(struct iio_dev *idev)
> >   		ret = bm1390_pressure_read(data, &data->buf.pressure);
> >   		if (ret) {
> >   			dev_warn(data->dev, "sample read failed %d\n", ret);
> > -			return false;
> > +			return true;
> >   		}
> >   	}
> >   
> > @@ -662,12 +665,13 @@ static irqreturn_t bm1390_trigger_handler(int irq, void *p)
> >   {
> >   	struct iio_poll_func *pf = p;
> >   	struct iio_dev *idev = pf->indio_dev;
> > -	bool result;
> >   
> > -	result = bm1390_handle_trigger(idev);
> > +	if (!bm1390_handle_trigger(idev))
> > +		return IRQ_NONE;  
> 
> I really like this better than hiding the IRQ_NONE case in IRQ_RETVAL().
> 
> Anyhow, I think we should still call the iio_trigger_notify_done() or 
> the bm1390_handle_trigger() will not see another IRQ? If this is the 
> case, then we only get this one IRQ_NONE returned, which is not enough 
> for the kernel to disable offending IRQ. So, badly behaving sensor/bus 
> shall hang the system. (Now, I didn't check this from the code, I just 
> think this was exactly the issue that got fixed by the d07bf43d175a).

Yes.  We do end up wedged if a trigger occurs as we then say 'no not
ours'.

> 
> >   	iio_trigger_notify_done(idev->trig);
> >   
> > -	return IRQ_RETVAL(result);
> > +	return IRQ_HANDLED;
> >   }
> >   
> >   /* Get timestamps and wake the thread if we need to read data */
> >   
> 
> Yours,
> 	-- Matti
> 
> 

