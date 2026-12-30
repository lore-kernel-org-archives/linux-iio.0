Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635274;
	b=xYFpT59XVA9tv97e+u0OKcDoEv4T13cv7Gm195wHNfQkIKNgqO0+cm1pM17R73E71KJt
	 72r8R94U79sRjz7qnMmrFjVwdsgJt26epAkv9iYfT2Y7tu+WenebUfMNp6GAAVy62+rSZ
	 b/IXIjVVRecn75BRfuvsQLVJEzDaNlQC8DMueaj++oBSrS4Jkozcq/LeYO0sF7eu3Orem
	 qcbJfLn3KLbduuxl+dFlDsGb4THyAT4wWpwr6C0rqgtEbNcriCzMnatqxX802jVqzw9fI
	 FX1P6/o3MeqjiunWnY0aeYAKQNMYWbwaOw1JnWC3Tp9KXvxr6leoKkiqzieFV8+7RZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IR1vqDITIZv7GIK75eRr12QX+Xb7KPh1WgUgjsb0Jmk=;
	b=McJ3XEd+sEYLie5q6rCF9p/9hgB0NH5Z93Vf+Y2bgQUxTmAjKfkV2y63vi32L/SvnkLO
	 BAN++Qy0/qaCW0TI7AvlgYUvj1OcIm6i5oFEk//sJLjigLkTjkFln1NDAaNLqB3F9P2z9
	 cDKkq4P/fpCibdGlB8B1K9E9M+3ZsDf+WEp+g8C5AymTvKmv4e1f6ibO/h1EEzaMKm2R4
	 rFEHpVuQMVB3tYJaEwOIa8SZO4j1Sqah/Op+J25kdwfUN3XN6k017KBoaXaILrQdrwdN/
	 fLdyc5GuVnIRLnT1lgZMd0mm6W6pTugomJ23/k8Rkjud0cgDwKCSmBLFmEP+tKkWqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJuxxUdu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6078606A31F;
	Wed, 30 Dec 2026 12:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJuxxUdu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08FCD1F000DB;
	Wed, 30 Dec 2026 12:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635274;
	bh=IR1vqDITIZv7GIK75eRr12QX+Xb7KPh1WgUgjsb0Jmk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dJuxxUduQuTqiBX45frCghYNi/TRnEhOsdsuJHVxmSx9dtPyYTAj727OUVzTqzyCU
	 kWBEXcs2/34nMOAj+jJ4mqS5hhIIIxzD6z+8n/V+G7GD3nFxDr0+Po7n0IiTno07p/
	 /7N4TOOks2TQ8+Wi2k3WgqyDKoNbbFk7/74ofs2EniqXb4ikcmwDzMCn1woIfHC6or
	 P8d8W8PeO/H4sXnFchmoOxZvFXQ8v29NxWIr2C6ht/vaF156lswzln4+3LZS0gDnVo
	 6K1nzoS3AQLge0dsuwinRyWUPuO9s0gaPS9DNZA60Jju4ymv1zgzCJeTLSzu3OvdpP
	 AH+PXyL9yC7IQ==
Date: Wed, 30 Dec 2026 12:54:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, crofts@kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor
 driver
Message-ID: <20261230125427.7f1741cf@jic23-hlaptop>
In-Reply-To: <20261214070108.1262207-1-tadilhusrev@gmail.com>
References: <20261214-isg5320a-v5-2-de5c0b012d65@gmail.com>
	<sashiko-outbox-267334@kernel.org>
	<20261214070108.1262207-1-tadilhusrev@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 10:01:08 +0300
Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com> wrote:

> Thanks. Going through the seven:
>=20
> 1) [Medium] pm_ops omits system sleep and IRQ suspend callbacks
>=20
> This one is deliberate. The driver is runtime-PM only on purpose: on
> system sleep the chip is left in whatever runtime state it is in, which
> matches the vendor driver (its suspend/resume only stop and restart its
> work items; they don't sleep the chip).
>=20
> The concrete failure modes don't seem to apply here:
>  - The IRQ is not a wakeup source, so suspend_device_irqs() masks it for
>    the whole suspend. The threaded handler therefore cannot run while
>    the parent I2C adapter is suspended, so the __i2c_check_suspended() /
>    -ESHUTDOWN path isn't reachable.
>  - A grip transition during suspend latches INT low; on resume
>    resume_device_irqs() re-enables the line and genirq resends the
>    pending edge (check_irq_resend()), so the handler runs, reads IRQSRC
>    and resyncs data->close. It does not stay wedged.
> I've verified an s2idle (freeze) suspend/resume cycle on the hardware; I
> have not verified a full mem suspend.
>=20
> The one case I can't dismiss is hibernation with actual power loss,
> where the setup table and IRQFUNC state would be lost. If the
> belt-and-braces form is preferred I'm happy to go back to
> DEFINE_RUNTIME_DEV_PM_OPS() so the chip is force-suspended/resumed
> across system sleep (that was in an earlier revision). I'll defer to
> Jonathan on which he'd rather see.

I'm fine with not covering all power management types fully.
It is common enough that they don't matter for a given usecase and
they can add a lot of complexity + verification requirements.
Those who need them can deal with that later.



