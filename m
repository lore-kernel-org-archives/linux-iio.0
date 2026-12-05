Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506350;
	b=lOWRUwqwT1xD7Acvn8ySSpXuubzCNszop8NCeI8b6+xsPbBRm7lXTh204hAGf7zVU0Ck
	 sLSMlECX55COrp2RBKimC+jjE8ruGLiZbG1gljwhQad3BSvmydqC+infR7jPXSC3Og5Wr
	 cHFxC+PdmbwD/xiIIQ21BE0vf0+WD6wjOLn5hetvwXLNTq3K83VaHKucUQ80pU/HTPYpU
	 UgM2/9QYW7EWze+p60FgMzZj4qGRabN5w1est4nM6wBTcrt25RYpddZk5ptcvm/NlFAMy
	 O/xY0ZSy6qlfYlQv53NgeY1DaKhCr9UDiXgwC0aCfdJURNG+tYaAlBJljSGt42DeKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2N/gVgm8nMZoVkJ7q2fBHhUlpMg0dziRt1c3LpbGK+k=;
	b=nLpMEYve8NFn/JagQ7qa7A4XO7R3dr5HU+w9zguVb4WlVa0sFwWamn/pRpCiiyNrorPJ
	 kuK0JFYbrCzysgeBZFdFg69at82bu5O+dwBcMNtLkIE3u8dijggB8ZRZAut5Z/iG9PV7P
	 Gr3QWI0tLiJ1ucxEnTu6DeslQlvOIC7FH2vHEEK0phx+YT3UoDJd5A//H5ciLkjjfC0lg
	 GI8iJaaOhLykXeOQyvKDwWtfe+LITyzJ9U/2Zfxd8x58gA7JAYCjAr+z4SJ3rsdwHZG7/
	 ObmjYC/HMWzLa0wQyxWuWeekltO9rmoriAWWUYitNYDMoPIZdqeFdGNrQNLS4eR9Gwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqHfK7++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9BF606A31F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 21:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqHfK7++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359511F0092B;
	Sat,  5 Dec 2026 21:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796506349;
	bh=2N/gVgm8nMZoVkJ7q2fBHhUlpMg0dziRt1c3LpbGK+k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DqHfK7++PBW5wrugjXv0BrIH4vFEi4We3+RZB/1YMdNCYXQN1+KxxI8QoHvWTGCpp
	 flg9DZZ9b0vKkNLavmRPspGF/I4bUAqTXh7OF9cEQFMcHi5D2J09YDniBbgmfI53oe
	 g61BxunRVMSWRyGzK8NpX3Xhqqyn59fMPEcpQkxBvxqC+i6Jvhen0aDxlOmUb8ElQT
	 bG4wM6fa1d8j2fz+ws5epYgBcm+0kOXL4sKhN7zYJcq7SjSAH5aVA9VRBCLIA9bDhI
	 C4vISF0e0pKs0uGqOjJowc6OUl8p0pxiwupJ3DnsHiyZW1fj+M10jXCU2GRNlStJHr
	 P2tJb9LDFsKuw==
Date: Sat, 5 Dec 2026 21:32:13 +0000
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
Message-ID: <20261205213213.37d13890@jic23-hlaptop>
In-Reply-To: <506f1cd1-94ed-4751-b558-40b206bdbe51@gmail.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
	<20261129-messing-fixes3323-v1-16-f01aa73aa628@oss.qualcomm.com>
	<6d2e75b8-2711-4144-911b-82a10751a08e@gmail.com>
	<20261130234510.35cb704c@jic23-hlaptop>
	<c10586c1-bf70-42e3-91cf-151e862834d8@gmail.com>
	<506f1cd1-94ed-4751-b558-40b206bdbe51@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 3 Dec 2026 10:11:18 +0200
Matti Vaittinen <mazziesaccount@gmail.com> wrote:

> On 02/12/2026 18:01, Matti Vaittinen wrote:
> > On 01/12/2026 01:45, Jonathan Cameron wrote: =20
> >> On Mon, 30 Nov 2026 13:03:23 +0200
> >> Matti Vaittinen <mazziesaccount@gmail.com> wrote:
> >> =20
> >>> On 29/11/2026 23:06, Jonathan Cameron wrote: =20
> >>>> From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> >>>>
> >>>> bm1390_handle_trigger() returns false both when the status register
> >>>> shows that data ready is not set and when reading the status or the
> >>>> pressure fails. bm1390_trigger_handler() then always calls
> >>>> iio_trigger_notify_done() but returns IRQ_RETVAL() of that result, s=
o a
> >>>> read error is reported as IRQ_NONE even though the trigger was handl=
ed
> >>>> and notified.
> >>>>
> >>>> Only return false from bm1390_handle_trigger() when data ready is not
> >>>> set, treating read errors as handled, =20
> >>>
> >>> I don't like this because, if we have a permanent error on
> >>> bus/controller preventing the read, then the IRQ is not acked from the
> >>> sensor. This is specifically why the code returned IRQ_NONE if read=20
> >>> failed.
> >>>
> >>> With the IRQ_NONE, the "IRQ storm" resulting from un-acked IRQs will
> >>> trigger the 'safety mechanism' disabling the IRQ from the host side. =
On
> >>> single processor systems (which are admittably getting rare), this can
> >>> be the difference between completely unresponsive, not debuggable
> >>> device, and a device which hangs for a while, and then spits the
> >>> "disabling IRQx nobody cared" print which is a strong hint regarding
> >>> what's going on. =20
> >>
> >> I fully agree with the argument for a general interrupt, but these
> >> aren't real interrupts=C2=A0 - those are on the trigger side of the
> >> trigger /pollfunc divide. =20
> >=20
> > Ah, right! I only now see this! (Dangnabbit, after I already wrote all=
=20
> > the other replies in this post - need to go edit them) =20
> I should have been doing something else, but this bugs me. Yeah, bugs :)
>=20
> So, I spent this morning pondering and drafted this:
>=20
> diff --git a/drivers/iio/pressure/rohm-bm1390.c=20
> b/drivers/iio/pressure/rohm-bm1390.c
> index 7a6a16cffb66..470395b7b07f 100644
> --- a/drivers/iio/pressure/rohm-bm1390.c
> +++ b/drivers/iio/pressure/rohm-bm1390.c
> @@ -56,6 +56,7 @@
>   #define BM1390_REG_FIFO_LVL            0x18
>   #define BM1390_MASK_FIFO_LVL           GENMASK(2, 0)
>   #define BM1390_REG_STATUS              0x19
> +#define BM1390_MASK_STATUS_DRDY                BIT(0)
>   #define BM1390_REG_PRESSURE_BASE       0x1a
>   #define BM1390_REG_TEMP_HI             0x1d
>   #define BM1390_REG_TEMP_LO             0x1e
> @@ -628,18 +629,26 @@ static bool bm1390_handle_trigger(struct iio_dev=20
> *idev)
>          struct bm1390_data *data =3D iio_priv(idev);
>          int ret, status;
>=20
> -       /* DRDY is acked by reading status reg */
> -       ret =3D regmap_read(data->regmap, BM1390_REG_STATUS, &status);
> -       if (ret || !status)
> -               return false;
> +       if (!iio_validate_own_trigger(idev, idev->trig)) {
> +       /*
> +        * DRDY is acked by reading status reg. If we use out own=20
> trigger, then
> +        * this is done at the device-IRQ and we can just skip it.
> +        */
> +               ret =3D regmap_read(data->regmap, BM1390_REG_STATUS, &sta=
tus);
> +               if (ret)
> +                       return true;
>=20
> -       dev_dbg(data->dev, "DRDY trig status 0x%x\n", status);
> +               if (!(status & BM1390_MASK_STATUS_DRDY))
> +                       return false;
> +
> +               dev_dbg(data->dev, "DRDY trig status 0x%x\n", status);
> +       }
>=20
>          if (test_bit(BM1390_CHAN_PRESSURE, idev->active_scan_mask)) {
>                  ret =3D bm1390_pressure_read(data, &data->buf.pressure);
>                  if (ret) {
>                          dev_warn(data->dev, "sample read failed %d\n",=20
> ret);
> -                       return false;
> +                       return true;
>                  }
>          }
>=20
> @@ -662,12 +671,13 @@ static irqreturn_t bm1390_trigger_handler(int irq,=
=20
> void *p)
>   {
>          struct iio_poll_func *pf =3D p;
>          struct iio_dev *idev =3D pf->indio_dev;
> -       bool result;
>=20
> -       result =3D bm1390_handle_trigger(idev);
> +       if (!bm1390_handle_trigger(idev))
> +               return IRQ_NONE;
> +
>          iio_trigger_notify_done(idev->trig);
>=20
> -       return IRQ_RETVAL(result);
> +       return IRQ_HANDLED;
>   }
>=20
>   /* Get timestamps and wake the thread if we need to read data */
> @@ -692,6 +702,16 @@ static irqreturn_t bm1390_irq_thread_handler(int=20
> irq, void *private)
>          guard(mutex)(&data->mutex);
>=20
>          if (data->trigger_enabled) {
> +               int ret, status;
> +
> +               /*
> +                * ACK the IRQ and ensure we have data available. Return
> +                * IRQ_NONE to prevent IRQ storm if this fails.
> +                */
> +               ret =3D regmap_read(data->regmap, BM1390_REG_STATUS, &sta=
tus);
> +               if (ret || !(status & BM1390_MASK_STATUS_DRDY))
> +                       return IRQ_NONE;
> +
>                  iio_trigger_poll_nested(data->trig);
>                  return IRQ_HANDLED;
>          }
>=20
> I will run the automated test set on this change. But as I mentioned, it=
=20
> doesn't cover much, and definitely not cases like using other triggers=20
> or causing an IRQ storm by failing bus access. Hence, I'd appreciate=20
> someone taking a good look at this.
>=20
> I'd especially love if, someone who knows how/when/by what the=20
> iio_dev->trigger and pollfunc->indio_dev gets populated, could verify my=
=20
> idea of checking if the bm1390_handle_trigger() was launched by our own=20
> trigger works. I am trying to use the iio_validate_own_trigger() for that.
>=20
> In a nutshell, the grand idea is to read the status in device IRQ=20
> handler, if DRDY (our trigger) is used. If this is the case, then we=20
> should omit this check in the bm1390_handle_trigger() - because the=20
> status register has been cleared by the read done already in IRQ=20
> handler. On the other hand, if our own trigger had not been used, then=20
> we should read the status in bm1390_handle_trigger(), so we know if we=20
> have valid data.

What sort of invalid data could we get?  Stale, or garbage, value
tearing etc?  If it's just stale, I think that data alignment across
multiple devices is more important than duplicates so we'd normally
just push the duplicate. If it's bad data that's a whole different problem.

Other than that, what you have here matches how I'd expect it to be done
and IIRC there are a bunch of other drivers doing similar already, though
more often for making sure they have valid timestamps than whether to read
a register or not. So it looks correct to me.

Thanks for looking into it.

Jonathan


>=20
> Does this look like a reasonable approach?
>=20
> Yours,
> 	-- Matti
>=20

