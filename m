Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035943;
	b=Ek+T285zp6ibuKuf794TTSWSc7o/KzllB1SpxSiWYSIk0lnwE0PxTR4Sfxbiaxt66g0T
	 hMFA9IAYVvLHiLUHNaJQavmhiatOIJCMP/Je9PkSbfBezRY/9ZitjJjbhoB3ZFIpuihZf
	 6KYHEgchrIkljJtyR4zKXLIYVUeEvi6ShoZlp+MxHCrYVnD4qVuBY/Acdr0K7fgmy4vtJ
	 x6a6/1BA04ewTq4PxG9LIYPqBIQUb+RlvJ999ESpyYXQnMHJYRRGRBLdx4O+FGqlBYfjs
	 6wnRLFGknZQdeGyx0lwbquvZevHPFVBOPDGETZPzK3o2DFrZxoMhLLkbw9TkJjbdVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NO+s/F+FWTMkWEfRjCZ1EU3Kd/zFsD+/2EfLT8GJ/H8=;
	b=rsU6nG9hGvBvRawG43Ex9aKEyjCKe1itIVqm1jGUo/WstaS2AslRN97/GMu4AYoOsK41
	 j5OaweQPVKW1iBnac33lIFWjgLIS+ibMBaTGgFTSKj5kTFPB4Ag2yj04u+UHxXa7gEccU
	 qoxFNN5ctWDMJOFF2l4ddLZCoZajDltwG87PnifTBGe/LOmfdnuqD5pwaJJ2yr14GveWr
	 cW8j+G5Ob4BtGaHvp9hslzMXCpX86Z2zcoXjiIMakLiRRQYT/WVQB9747826AAP4UrrCU
	 OGbIUJJTzXZg7lsfyw5n4q4C02mjvlyV9dLgi/MPszETnH3t+9cAP03EK7ohd9Qx5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPVd5hg1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9833606A31A;
	Sat, 12 Dec 2026 00:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPVd5hg1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17BD61F01562;
	Sat, 12 Dec 2026 00:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035943;
	bh=NO+s/F+FWTMkWEfRjCZ1EU3Kd/zFsD+/2EfLT8GJ/H8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HPVd5hg1vp8SXrAhcxdqRTPkvdfX1aSYJg4FzraKXVFkUWY8ue7LaCwuluiCfDQQB
	 58eW/jSbxdemj9gLNvwmFtdJFS19V8vdbZmIPko1wBLJgddAjRfXTd3uCB6geng+ny
	 v6CTlgyQ9VKbIiS5xfoouHzKwnnWrC7jLKksrEOTM7xURDuEGRQD5494yYy/0HcQP0
	 d3Cc2xghna3BchZO9eL0g+uZLR/ZcnWZI8Qilt/iNYTMfwtlyNg3q+0qlfPUxOuMql
	 ofjScgX4ACI+67r0puUDrY9wnVxMu5ljwbtJ57jY+HhMHs09YxSoD+Wac7YlBwEWen
	 S4fZVNi6DD1Mw==
Date: Sat, 12 Dec 2026 00:38:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Yasin Lee <yasin.lee.x@gmail.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 01/12] iio: proximity: hx9023s: Validate firmware size
 and register count bounds
Message-ID: <20261212003856.77740c71@jic23-hlaptop>
In-Reply-To: <20261211165831.86bdf832671e8210@analog.com>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-2-lee@kernel.org>
	<20261211165831.86bdf832671e8210@analog.com>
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

On Fri, 11 Dec 2026 16:58:31 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 11 Dec 2026 15:29:15 +0000, Lee Jones wrote:
> > hx9023s_send_cfg() reads header offsets and reg_count from the loaded
> > firmware blob and iterates reg_count register pairs in
> > hx9023s_bin_load() without validating fw->size against FW_DATA_OFFSET
> > or reg_count * 2.  A truncated or malformed firmware image causes
> > out-of-bounds slab reads.  In addition, returning early before
> > release_firmware() leaks the firmware struct.
> >
> > Validate fw->size >=3D FW_DATA_OFFSET and reg_count * 2 <=3D fw_size -
> > FW_DATA_OFFSET, and move release_firmware(fw) into hx9023s_cfg_update()
> > so it always runs after hx9023s_send_cfg().
> >
> > Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file pars=
ing functionality")
> > Closes: https://sashiko.dev/#/bug/linux-ad6e310c-4cd2-4af3-86df-fcd333a=
b1b2d
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > --- =20
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>

Some speculative, but I'm going to queue this now. If Yasin
has time to take a look at this and the other stuff I have queued up
for this driver that would be great.

Applied to the fixes-togreg branch of iio.git but note I'll be
rebasing that on rc1 and might not push it out for next until then

Thanks,

Jonathan
