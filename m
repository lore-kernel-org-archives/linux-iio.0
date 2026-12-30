Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635457;
	b=M4g7/zRUof+wccrZHTj1EOAmWmEdB4E4SvbZqwW9A0K/sJFJL/dgp/UAhJMv25xGEs18
	 UWbhzzfVvJbixi8/AlinLBHwtNEVlFvgZrlBHkQ6pefCP4oaEbE+my0P4cyKdUg/6SS5C
	 mEuRerHuF/fofwJaKkdwuQlIj7WrjRfxDzfCm/PuI2SlrZwJZwh73H8v+ThwZ2B28iZvP
	 F+QEfhaNjkrycwQAMGI9BuXWU9ew/zpb0xahx9RqdNGzP/MniWKf5cE8o7ppnBP9IDTyH
	 lw3q0yWiBa2KTb/xYJNd9BDYrWF80GYPiDx8k4pR2oIPzSh9E8GtM9yWwpoFqFgukPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3kH60+Unnd7mmzxV1y57NU07uSQuqo2HGAF9W3gcGcc=;
	b=MskToyFUMlZMXVl3z8VwppVOvJAFfemI9PpVNW9T7lJid7qE5aEn4Hk+molmZJO4QlnE
	 1diUkCYKkRvUTGlSPYOl9R2CAawMYbezrYB6TAHSUSq2XFPh5VR4+H2j+4F05f+9FnhXR
	 T2UapEuFwEmB3q+93Ld4Fq84pHvpn/DJDYkBOv5itGmCZJmfagudgCqkFfNcbx+fIm5IY
	 GOZHszLcOetjADkR1e7KtSB9VTUr19cRc8Kj3x9Q32ea0YYsRSf8RnTwOlYlpmSIiMLJF
	 SmKkR5HkwHf/XHc0BNinLw3d3RS5NIOFkYaybL3FttPxMxy/vWHEu557s24vYkWM3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEbfRBlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4DF606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEbfRBlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71021F000D9;
	Wed, 30 Dec 2026 12:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635456;
	bh=3kH60+Unnd7mmzxV1y57NU07uSQuqo2HGAF9W3gcGcc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iEbfRBlXxxLylpA2O5o7HpCYKkfM0vl1xZJ3GwcPvGZ3a4HTWUMV4oeTeahXYTYEr
	 /fbipnGk1YVlyeP0cJdSKKVeUbm51LVGTTFA/ct9MqHv7RbSFuhcdafJe+zum8g+p9
	 xCoPwVny3TsGRRaFZ3mOyo//lMQrMGQDhak6DLAEZMG7DSDDB2NSC/eJLIDBRowLcJ
	 WIk3fk2Z1Ol0a7U00DetzG5SvAIl1L9sQ7xy4tO8YlzUk0ZncrOgi4JVayzm1qlqG/
	 Z0htlvuIGwesPuujwmjJSpJMKo0z7eOncTXJyYJEkCs4ZokD+NhlDuZzrWGS4blTJd
	 5vhbEPRod5jKw==
Date: Wed, 30 Dec 2026 12:57:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: weidongw@illinois.edu, Crt Mori <cmo@melexis.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 0/2] iio: temperature: mlx9063x: Reject zero
 emissivity
Message-ID: <20261230125730.0056e1f5@jic23-hlaptop>
In-Reply-To: <ayqbis-ReeuB_NZI@ashevche-desk.local>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
	<ayqbis-ReeuB_NZI@ashevche-desk.local>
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

On Tue, 22 Dec 2026 17:47:22 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Dec 21, 2026 at 04:42:48PM -0600, Weidong Wang via B4 Relay wrote:
> > mlx90632 and mlx90635 accept emissivity values below 0.001, which are
> > stored as 0, and the next object temperature read then divides by a
> > value proportional to the emissivity. Patch 1 fixes mlx90632, patch 2
> > the same check in mlx90635.  
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> with a nit-pick per patch.
> 
> Also assuming that the val2 is guaranteed to be < 1000000, otherwise we will
> have again a problematic case.
> 
I guess you probably don't mind too much about the nit-pick so I've applied
as is (with your tags)

Applied to the fixes-togreg branch of iio.git. I'll rebase that on rc1 so
probably still time for any additional feedback to be taken into account.

Also marked for stable.

Thanks,

Jonathan


