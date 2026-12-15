Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345241;
	b=zcTGeR0DXKj3U8Isjj4DL/CXtyQ9Q1R8s6aFZL/C3lVvAJExUToqUlbfPTRmGOGkGNA1
	 2MNAlMBGx2eFehEmsv2GRERbaTdqPUv2EIRgP8dcXHRyxf5MQoR0KQHqtcAeQVDbXy8Z3
	 w5NF/GIXMWD7rFkcJ2E/P5/Py9cxMOfjk/7SAbYHHk+0pVkj4ZwsP7ysV/NiNPPK2/QGe
	 rC8dmNpl/biF1Wnf66k1RLR6rfGYR1S0ScKgDl5mJKKhPYl6oyR9xUi3t+wbcVmt3j0we
	 N4ZhFuJSVESgqolAWb9J2FzRbW1Vu+4H3wm3Na+TKEQYEydXug56duOagn+AUCconBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345241;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YH/hQoP5/3uNCC3lyAo7x/cTG5Qa71MVCLRCO544+P4=;
	b=vm0tesRydt4ztKKmVid1RLrt9Cw4b/giZnQXcpmVlwUx2vaCxc7ye2btplkLs6jQTVIQ
	 rDeIDbuhrjaMbdU6tW6CS/fuZpbCN4Z2WwRUs4hgogZAFf7Dd0VvpyPs7PJ03/cMHVqfx
	 sqPYiDatRZS/f2lQmsBs5Cgv8+Fztyp/AqS1zPdbWAMQ7DEho8mtVzOD96JWP989bHT3i
	 8Ms4apCQ0enPYPKKjPw6seIo/rgB5uKn9ciC41M1dwwCbMjJJIpp3GwHlXzUM3pjeDLEQ
	 Utijc8RweNtKoNExqXgQ65toapU7FnjmeHxfiyGan96Dbw2WtXYkhDKdEjLO24c8xfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ougGZM4u;
	arc=none smtp.remote-ip=95.215.58.177
Received: from mta1.migadu.com (out-177.mta1.migadu.com [95.215.58.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB041606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 14:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB041606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ougGZM4u
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lqZrBq4EWNhafjWnYrBlC4ndLGsFqFK2dYH2TjCKi3k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797345238; v=1; x=1797950038;
 b=ougGZM4ugickQJ594WUQqkhnsO95mrG7jq3a9ILTOzt/TfvIspNKSRLrNJyz9D6PxERLWQIX
 gxwfWD3NZoJDZYpIdmxMtIII1L2FMGxgepqL3Cwrk0Qx5O5ClC/Fannvj968kq31lPeoxMfg82+
 Dp7FV6xbJEeWzX13PwaYK5bc=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fccf2321a904afe6;
	Tue, 15 Dec 2026 14:33:57 +0000
X-Mizu-Trace-ID: fccf2321a904afe6
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 16/18] iio: accel: mxc6255: support mount matrix
From: Siratul Islam <siratul.islam@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, hexin@hexin.host, 
 linux-iio@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com
In-Reply-To: <20261205004836.6dc38fa0@jic23-hlaptop>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
 <20261130-work-v2-16-9eccecc71702@hexin.host>
 <aw6hoAxd_hoYULZJ@ashevche-desk.local>
 <20261205004836.6dc38fa0@jic23-hlaptop>
Date: Tue, 15 Dec 2026 20:33:46 +0600
Message-Id: <179734522651.5577.7374242237738206157.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797345231; l=1035;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=lqZrBq4EWNhafjWnYrBlC4ndLGsFqFK2dYH2TjCKi3k=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHHE/4ySQdudp9BPBN/Nl+RAzcCqCmkZDjYa4esLf3a+WAPttV72KVS6WIPpY2z//j/Q+8xKSFG
 UZChIGgawKgU=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On 2026-12-05 00:48:36+00:00, Jonathan Cameron wrote:
> On Tue, 1 Dec 2026 12:29:52 +0200
...
> So it might end up being something like
> 
> iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev);
> that would grab the mount matrix, stash it in iio_opaque.
> 
> Then a magic bit in iio_info_mask_* that is handled different from the others
> so that we keep the channel association and 'shared_by' that ext_info is giving us.
> You'd need to add something in iio_device_add_info_mask_type() I think.
> 
> Hence I'm not sure this won't end up uglier than the current repetition with
> the heavy lifting already being done by core helpers, the drivers are just
> stitching that together.
> 
> So it's one of those 'show me the code' situations.  If anyone is
> looking at this, base it on my testing tree as Rodrigo just rewrote
> how we handle the attributes (I picked that up earlier today)
I'll give this a shot, assuming I'm not stepping on anyone's tows.
> 
> Thanks,
> 
> Jonathan


