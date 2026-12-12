Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119121;
	b=KEI9kTuHtofsu2So4t6OT500uFZOlLNFCn35qx4gc/YLAlu8hrsMhyDl896fwOAtc6/k
	 hlo9du0Y/yHtjP7to+KTq5tP2cHVHtDCimeUb/+GQImDsYB9X0QF5DN6eEMiG95kfyGYy
	 0NJzc3gpbaZBvqWVSAGC1ZugmXnyve5X7bOiOE4Tpy7prFfOtN9ewjDwd7qwB8Xm5pND2
	 D31oXQvrYxJB89W2qEDoAJWH/Ed+/E38OzinwBd5mY9DNEb1zrmMnv7PF6ObzCmfDjdtC
	 FL08rSNe+QQ3yr8pEfXTUzUxAHxucqeFyNETvPj432klayshZg/6aJDbhR3WENPR0tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jr+pfjCtXl3ZlhRrJFEkLKLo7W5xlqKXL3ry0vVarYA=;
	b=WjYlO5bPAQrk52FFBANVh0hPpdljdnd0Oy9pArotnvRr63/FeNyxp5PzaF32je+xu+Ah
	 DBmcvv91KpVA/CObDaYDYbZjI76zK8h/Lh/FMC3pvaVos23i5na1Oy4zO/MA6I2o2Vngt
	 +qciUl9V4JJG5Z5TvJZypR3q0wQ7ChYjMjMW5MVr2mKB2R40xqttv4r8X1SMxhpqiNRlH
	 7l3cA3BXvqxBajw+rMahybprYOypX1YWnxWcP2i3jHN3e7O/Ou8uqT/JF3Z6dyJM9bm6z
	 gYiXCsBnevFHnPg6rRsia2gr5VgP45k44bKYzn3SZeG8vjK1t1ljefghux4ax0qX4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsdBVw90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5E5606A31D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 23:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsdBVw90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06731F00936;
	Sat, 12 Dec 2026 23:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797119121;
	bh=jr+pfjCtXl3ZlhRrJFEkLKLo7W5xlqKXL3ry0vVarYA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NsdBVw90FXoUDM/O40cpVe4/C3pMvWrW9mn9Tb+T9An7ck3RE0PEVxq6U9Zq9gWFb
	 /tLhwjGfgNwaqNVWlB/5F2XY42CKEgZCrtquegAz6FoHBW5mJBVJXMK+H1or0P9qdl
	 hTIKj6wfWrF6ihP3jVRLWXNtEI/HUHYH2huwlP/p8ZKi7F0DcECN7dq0YPDxNngW/N
	 rmf/h0yZq5QyZMK3kqfLvNCp9/jzNi2KKG6K+GtkG060mt7XCFjgoWQrEvyeNr3zlQ
	 l9jwdAjH1FU+rOMIeqEsjY765DjGmNS8ib/5CIC8AKpHEDZWrWbLGcg6rSLMhB1jZ5
	 vLkb3Y4cHCvQg==
Date: Sat, 12 Dec 2026 23:45:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Vineet Thakran <vineet789thakran@gmail.com>, linux-iio@vger.kernel.org,
 Kevin Tsai <ktsai@capellamicro.com>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 0/3] iio: light: cm3232: fix power-down, locking and
 calibscale validation
Message-ID: <20261212234514.494517a4@jic23-hlaptop>
In-Reply-To: <ax0qtN97gsyHFd-_@ashevche-desk.local>
References: <20261212100252.119056-1-vineet789thakran@gmail.com>
	<ax0qtN97gsyHFd-_@ashevche-desk.local>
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

On Sat, 12 Dec 2026 13:06:28 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sat, Dec 12, 2026 at 10:02:49AM +0000, Vineet Thakran wrote:
> > This series fixes three bugs in the cm3232 ambient light sensor driver,
> > all present since the driver was added:
> > 
> > 1. cm3232_remove() shuts the sensor down before unregistering the IIO
> >    device, so sysfs accesses in between can read a shut-down sensor or
> >    turn it back on. Also, a probe failure after the sensor was turned
> >    on leaves it powered on.
> > 2. Nothing serializes the read-modify-write of the cached command
> >    register (and calibscale) between read_raw(), write_raw(), suspend
> >    and resume.
> > 3. in_illuminance_calibscale accepts zero, negative and fractional
> >    values, which give meaningless lux readings.
> > 
> > Patch 2 uses guard() and devm_mutex_init(), so older stable trees will
> > need a manual backport of it.  
> 
> The series LGTM,
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> but see a nit-pick against patch 1.
Tweaked and applied to the fixes-togreg branch of iio.git.

Hmm. Getting quite a lot of stuff queued. Maybe I'll have
enough time tot sneak in another fixes series pull request
pre merge window.  Lets see how it (+ Jet lag in second half
of week) goes.

Jonathan

> 

