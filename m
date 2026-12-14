Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257322;
	b=bGv1TkkxkPc5f0FdFTfnGrw+v37PxxZfJkyjyjXGPtPJ/1kpALp14i9Fvfp9ePQJhXEz
	 4oHGxIN12wNRIaoKXcTwq9AdH0V0wQWsk9msvo/1ld/kJZpv3/kCL1HOYIY/1j9K3AJOW
	 EDr6t2L9gkbFgqYxSmPa8hu8JSotAdasF695SADL9OnTTc4A3CIWDoouoEqryqfeK1qkS
	 26QaPgfj9W4altp8wvAQPjw9tcsS/el3QA++4c0bNXxC47DxQga+AgkSVB1N+E8ujDs0n
	 AP+cvmTmz8WF8HLr7O/g1kG7y0AXv2MAul6YKJMEtpjwN9DGzq988u0+FRKyPFCAwDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
	b=l6R0+vkeUeQeykgtj6J79P5xEVAq3zFoCImuBbpU/ZZL/jIJn//Uplqb6G65mCKfI/M0
	 ArWnccES2gn/ag8kQ3u7MupTbxZLGl7Sa6+mOpG5VkS70NhhxhmEiS1hliho+dUiJYQbV
	 xYfib43YTU5g5MPEx4QK8CB9naEMAGujF7eK9ygjAoUP7/DeDFdweVGBtW3OVu3gTvfh+
	 MBOPPLUbDG7DZ/oxfAZc74AmJDhIqrReA2IxRyfZ6ffIbUktVEoM8SaB52hPe9W9QHIjG
	 t9uNJT+yfp5WiHx68CUFwTPtob+gJaFY4AWKLnlKXEux9Mnwt08RP3qAydgnUz/eE+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZC2Yiju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D342606A329
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D342606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZC2Yiju
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b595601695so30310847b3.3
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257321; cv=none;
        d=google.com; s=arc-20260327;
        b=V4R0XA3++y3DIV17zP95mR08x13tWtoxwSrD+vosKvRVJ2ptSGtVwaJwF1G6BjPoZQ
         /reicZ/yZZUEhTJ9sUwz/j8wnCFp88Sm2dKCurVWVQt3EdFtvJ2AmEt1nyBI2x1SMkIV
         FBPJepEfmecroF+T74eB6kJifq/bd8RuL+94fLmDY2dVGuttYi5Q+2JGI4N9M9j3gT/b
         4gDOowaguF2xKboAWgwA0/r04eIr3zf51Rhro+HGa/mcHgroyANke6uZEGyU8ausspRM
         3dXcTI/sZB3XojgbvyPMwTLuOEyr0Ipt7TuPqsl1reIZZSroNjIz62VDbjTbxFL76jIG
         jWCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        fh=rb13n4cc/QEzLQP+N/zW5OFfKt90CvUXyOdoTYHYnmI=;
        b=Z+gFU3Qh/pSxjSLTuupI9GzhqB60hTJrpxnNBBoKNvoeAeLVc8RphIPNh5IX0lTOix
         Wz8JxydmDiJPSYGTgRHwAfTi4pt/OngTEvF+9XIt+a0aOPpcT8+wxrrKUYuP86AOE3Un
         M1d0Ub6rjSU479O7vCSPdT2vNofY/q+X9ldUY7poEjR1ezbNqAeFgpB3saqXt9OyFJIJ
         BLFMP2h/vTSPzf4sfBW4sR22UAgVqlJGw3y4jd3iXJV8f2hM3j/dqNbO7KtLt0ddJBHZ
         yhbwyNPTC0wc+e6pcXXywPs8577PtnrAgm6pRC4b+e4cQBpzX7hIn/w3CK0sw8fVdquT
         /RMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257321; x=1797862121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        b=NZC2Yijum/SMipPUYtQfAw0q/tTKt3tmDoDQmyvOIDcwrd8c8dANtI3gGFNkir0Rn+
         pMpzdJIywyd0FXuFUzR2HXMoRtWYLy/yA9JLaoyjmcGS9jmyQjxL1PB285YaWkibwfI6
         5SW4MJ5Lu4YURm0iExxmJ1P9CLrRxrb9YTdbr0cCzfRND2zGNdpveVe8iTV4eRGvOPJn
         bgIjXrAGBpS4NZlDPmBh1Xg8IklVMx6k1NnNnEyjdIRxRl+k2wA2APqxz4xsuOomKqvf
         +8c/McgaBhOHsX1da4hpw+hW/+1PFZMB09N8upkE049Wjr1eZJwsYKXKl/TwCwO06U6I
         LYHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257321; x=1797862121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        b=boF7CWCWhRqIXh4ub7I0lTjc9z3jDf2ymMsz8JwbrrNgNss/aLOCMl+TuPxzOIbGi0
         VFzwu9pikx0sl1X5US4lOlcJLvuR3nkPU/BJo68k0DegHoLqNx5+NuNOj3rVd6OAICnj
         GNU800Ef8ualwLvYieZr1+fSY9DaQQ+qHDe7J3huRqjSYrwc1zsH6s7jtdAAcyrqlFRr
         mYpG+qclVHYyohGOKNaUlb8gkKqO30cLA5swllmUsXMx23AO3jg9dtJD8A7hcV89hEfj
         vNZJF1V9/Xq4waRV/GYH/W9FKo2z1JLzczttNMNgggsbiPuZekv3hi7tti4VjIAYV3uj
         slqQ==
X-Forwarded-Encrypted: i=1; AL+hErEXz6f4erc/VLLi83htgMfCTQhpBTyRFUbkY3ZCL13SQ6TxU5i6ehg9YkRwzwq07Wz8iFgSOb3PGRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqv2dsznRx0Am1xl5heivE2jdGznTtiwPMmnB7nOK1c9OKReRq
	4QUgJunIQ8m2StGq8iDGu+GfoKSTfmWgGmmj0XmNKBE0R/pq7f2gMx/MmJSgywk5oKn75ui43tQ
	XdzIshj6mCsSWvTux4sL4V1gd4fsXaK4=
X-Gm-Gg: AZFdTZfnrdOelAVsryVUQFab3QHQICuhVe9vsadyYqpSgRtr5BnSsE1XGoKFTdzvyiH
	KUckrKJCToX2t4LzayaAeDM6yPZLjX4Kk3vVCNh8Ei1iVSDs8ZMMWlq0JftEZsv7lPJ44Dhg+qm
	h3cEImD+hxjtxmSJS/GeB94w7Q5r3JYSsbPE4snPsafu9tL2lmYmOUWG8E8aG9gTR9C9J52vOWT
	47UzZiMwvkVZYlbtpbafKEPMEVqFGylN65GDifIdX9KgGrHzubW3RNxGzk4hXWqHPdmOMfmIX6p
	XzMxrWpdRni2bdFwgyhnqQKR975ru7FlVGh+WNCPmPf5p8IddSce2GUjz5/xrUV3Wack92WE1AI
	8y/HmD7ENCm+2UhtRdc41S7cS7RmkPJtEMldBbGnDlv2xKRBk+HYlkcD7VQ==
X-Received: by 2002:a05:690c:6f88:b0:8b2:9c73:95aa with SMTP id
 00721157ae682-8b7776f53d0mr26447897b3.68.1797257320978; Mon, 14 Dec 2026
 06:08:40 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com> <ax23xaxI3gyR3EDr@ashevche-desk.local>
In-Reply-To: <ax23xaxI3gyR3EDr@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Mon, 14 Dec 2026 19:38:29 +0530
X-Gm-Features: Aa3M54qYTbK1II7r24Rud-v2S9uzYpc1_S8FH2xSYlwlcM6LMINWYw52Qjl2IOI
Message-ID: <CAPDQrT_L4ipO14A5G1W+t1tqmdC0xd23YhOZzV4hDL7etmiJjw@mail.gmail.com>
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026, Andy Shevchenko wrote:
> But is it just about memory? The new call is asynchronous, right? It does=
n't
> fill the buffer while sending data.

Both spi_write() and spi_write_then_read() are synchronous: spi_write() cal=
ls
spi_sync_transfer(), and spi_write_then_read() copies txbuf into its intern=
al
DMA-safe local_buf via memcpy() and then calls spi_sync() before returning.

> Alternatively we can guarantee the buffer to be from a heap, then no prob=
lem
> with spi_write(), right?

Yes, using a heap-allocated (or DMA-aligned) buffer with spi_write() would =
also
be DMA-safe. I used spi_write_then_read(..., NULL, 0) because
adt7316_spi_multi_read() already uses spi_write_then_read(), and it avoids
extra kmalloc/kfree boilerplate for small transfers (<=3D SPI_BUFSIZ).

If you and Jonathan prefer switching to a heap-allocated buffer for spi_wri=
te()
instead, I am happy to send a v2.

regards,
Ashmit


On Sun, Dec 13, 2026 at 2:38=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> > In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-alloca=
ted
> > buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> > controllers may perform DMA directly on spi_write() buffers, passing st=
ack
> > memory is not DMA-safe and can trigger DMA-API warnings or corrupt memo=
ry
> > when CONFIG_VMAP_STACK is enabled.
> >
> > Replace both spi_write() calls with spi_write_then_read(), which uses a=
n
> > internal DMA-safe bounce buffer.
>
> But is it just about memory? The new call is asynchronous, right? It does=
n't
> fill the buffer while sending data.
>
> Alternatively we can guarantee the buffer to be from a heap, then no prob=
lem
> with spi_write(), right?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
