Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907672;
	b=zYq5IrxDBUYaQrLpmD7tjBSsVR9HttmRooyTJPUdUewYrrRIZN/UwZTdHT6r6SqwTSs7
	 gZqUZMnIvX4zDXf6HNLOCoufoYhNqHnOLBTj3mOB01JeCHu+bLmbRnaiVA3jsAWtoxjSX
	 lRb7ha/scb8mZh4DkBijqQag+qMdYvdRtCWKGpjQ1mCnkHFzH8rP5qpLY8CDYPT31AFjw
	 +gVT9g8UVaL403Yd7nNz4aiPOvCbo8kzeAGEU5pBMhPK35WTQt2xn3LiQy1b2F1Lt4gH8
	 wq+VxXsczhI2CsETMwFpCaFaBwrlq1YilrFqB6csn/GRRe08e5Zu9ILDXcI4/ET24SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kSime6NEV3MVtVfFr8E/4/Z000L7trewLwibrJIVcFE=;
	b=anAiHePwG/P/obcb2dBl0YWxLajvT1T5d8Hmn9CKywSSDVhSZIU/vBxaThpxaWdbuAJW
	 r1jbIg1hsa5uoH7XNkyc5RlCNmMO9N+mvwcE1NIrDUhJIAB85sbWQCXJP9UM61sLUDj1w
	 TQCsbT3m30eiUM0vg0T3vb2VjbzN3YvIGgQ/CYCiaP9xLyXlqcKPVl/MbUPB3kC58p24i
	 ZKEBA7IGewefVRe8QNezFUqd1AHVe6RctUI92seNkGQZeV4oFKHMBLx2oP/uGAK/H3Z2D
	 ku00adZXrNkIUibUf5N3j0O3YcAkiUlTENoG8kX68IBwGzQrWlxVaRj7h7G9TNtzE9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezfBrXlP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83252606A31C;
	Sat, 28 Nov 2026 23:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezfBrXlP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1A91F00893;
	Sat, 28 Nov 2026 23:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795907672;
	bh=kSime6NEV3MVtVfFr8E/4/Z000L7trewLwibrJIVcFE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ezfBrXlPJqlAlvhmOUKZ924QeHhuyKu41LioXAkpjhn4Xp+mLrDqUnUj00ezjCFri
	 S1OGMI77csMoSeCZmR/kqkK9NEkgmidsZZyXavPmUbsx/5r6FmWsPSsUHGMAK5aM6E
	 kP6VR373ELhBHaeoqGMo9OG3A0r3y5jix35iq/zPSWkgiWL9A+egrs2JHcIk1XA8Pc
	 0u40s2AUm6L9DeOR37w85VeU1E/gSNRgY4xA0KCH2bvcGUaAo4yHlwE6Rof0j4yjl4
	 VQQavAzfPFrhAUEr60i//BBdhpPshsQ2qiflocilL92dAk+hftoHHsJrJB9hibxuam
	 6ZlA+lC3kpRNQ==
Date: Sat, 28 Nov 2026 23:14:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Lucas Stankus <lucas.p.stankus@gmail.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandru Ardelean <ardeleanalex@gmail.com>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 3/7] iio: accel: adxl313: Reject sub-base ODR codes
 in adxl313_read_raw()
Message-ID: <20261128231428.42022109@jic23-hlaptop>
In-Reply-To: <20261123075122.373060-4-lee@kernel.org>
References: <20261123075122.373060-1-lee@kernel.org>
	<20261123075122.373060-4-lee@kernel.org>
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

On Mon, 23 Nov 2026 07:50:29 +0000
Lee Jones <lee@kernel.org> wrote:

> When reading IIO_CHAN_INFO_SAMP_FREQ, adxl313_read_raw() extracts the
> 4-bit rate field (0..15) from ADXL313_REG_BW_RATE and subtracts
> ADXL313_RATE_BASE (6) to index adxl313_odr_freqs[].
> 
> ADXL312 and ADXL314 support sub-6.25 Hz rate codes 0..5 and do not
> perform a soft reset during setup, and debugfs register writes or a
> faulty bus read can likewise yield codes below ADXL313_RATE_BASE.  When
> that happens, subtracting ADXL313_RATE_BASE produces a negative index
> and reads before the start of adxl313_odr_freqs[].
> 
> Return -ERANGE if the rate field is below ADXL313_RATE_BASE.
> 
> Fixes: 636d44633039 ("iio: accel: Add driver support for ADXL313")
> Closes: https://sashiko.dev/#/bug/linux-d6086ee0-d732-43b6-b8ac-24e5bf86a9f8
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
Applied to the fixes-togreg branch of iio.git.

Thanks,

Jonathan
