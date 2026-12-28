Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461546;
	b=1rm3Heif4479Hzn7Cow26Vl2BVKdhtI/4F9vpX0KuVTy8iK2OKwXBCHIuRUyPKouJWDY
	 vfwwq1DYfdxqARtQMQ8s1kW1wJ3JXOsxFij8ZxukgyWqCGQhNooK9JYIfLGSDOKZDWn/S
	 8VWgZJHbZ3fxpNDWxl9Kq5m6a0W3Jf3j05MrajcpXXVvNfuLGBkW+R0dfN6jH60oKruIg
	 PcXPzScTZWJxqdPrcY8gtQu+oY9n3iWWvUv16YTb0qYdWdv+WUfBYW+b/zmr/b0HoeBOp
	 S8h/DgavLLJ9aM1/Ds9NmstFuialfitrsp2gWmMRHjtKP+j3BuLJE4iZU9k9IMOIf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461546;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L7G9XeUu7SZzYqYa8aOBbjQWBfYDOVaSL5keNP3gS8k=;
	b=QJ6toXLeDCg676R0Gg/yigu3gSTaZUOtBfq7LmDLfYAjdK+tidlt8a1EeZTSrl61POsX
	 NmQuheMuSLwqFh8KBQCmfUko1JLQ/OfPZQ5A7rR+eFEKWGrfXBuynCmEAqCl3RlinGSS5
	 4CLWeL9n8UyHtGJZtjtmdDRJRMnPYVMYMoL4FdXaTdkC9z9U4ZVkAQEVBB9VaHS93QTuA
	 KCl/4lxKOgqasJqthXsZUFFrG99krlSTIVJ3zvajI+USXC+ieOPIMDYTkrAS7xjtG6mc8
	 otZYAwsMmE06UTVw7/4MOhdTbw3TxcEAI1RcseTh96gcVTwmcHzlVJCe62uZVn7k7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ4jo5K4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B73606A31F;
	Mon, 28 Dec 2026 12:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ4jo5K4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3E131F000D9;
	Mon, 28 Dec 2026 12:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461546;
	bh=L7G9XeUu7SZzYqYa8aOBbjQWBfYDOVaSL5keNP3gS8k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GJ4jo5K4bYgHqEFa3p3HoCTX0BT2/WddjkGPwDT2Q7lU+ZE0LioK0utWnow7fLE9S
	 qH9CqhSsk/s4BemLoCjujL/WDncXKEBACGUB6mGLcvaGIqOEKGt/oSdX1J6KCAGeVi
	 vMIn2k/2QFZ9mnJPkyY1DVtYbLYVSOmshH9vmkvJI5J0lXT6DTuwJQZgSN7cTdv2M1
	 Rw8M2dcvGvMsAggf824yiMxlI6iF5Sdjtcw+a+DxgFeaW3VDnTmx1fJ2pVUB8j9DAL
	 AKOlR/EnPKtZvZIjDK0ol0qhzNZpQD+Qc0YbBdQwZTTXmJjy19GqFFkTyuKTTO8F96
	 cbELfqF8ac49g==
Date: Mon, 28 Dec 2026 12:38:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Cc: nanami@yosoro.hk, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siratul Islam
 <siratul.islam@linux.dev>, Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?=
 <u.kleine-koenig@baylibre.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] iio: imu: Add support for QST QMI8658C
Message-ID: <20261228123855.6fd2e978@jic23-hlaptop>
In-Reply-To: <20261223172244.07797042@jic23-hlaptop>
References: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
	<20261223172244.07797042@jic23-hlaptop>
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

On Wed, 23 Dec 2026 17:22:44 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 23 Dec 2026 18:28:14 +0800
> Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org> wrote:
> 
> > This series adds Device Tree bindings and an I2C IIO driver for the QST
> > QMI8658C 6-axis IMU (3-axis accelerometer, 3-axis gyroscope, and die
> > temperature sensor).
> > 
> > None of the existing drivers under drivers/iio/imu/ or the QST
> > magnetometer drivers (qmc5883l, qmc6308) match this chip: the QMI8658C
> > uses the QST/FIS2108 register layout (WHO_AM_I 0x05 at 0x00,
> > CTRL1..CTRL9 at 0x02..0x0a, contiguous 16-bit output registers at
> > 0x33..0x40, soft reset 0xb0 to 0x60, and coupled 6DOF/accel-only ODR
> > encodings).
> > 
> > As an initial driver policy to keep the shared 6DOF ODR table, both
> > accelerometer and gyroscope remain enabled while the device is bound and
> > are read via I2C direct-mode transfers; hardware FIFO buffering and
> > runtime PM are left for follow-up patches. Tested on a Raspberry Pi 4B
> > over I2C (0x6b, REVISION_ID 0x7b).  
> 
> All looks good to me, but I'll let it sit on list a while so others
> including the DT folk have time to take a look.
> 
> That may or may not take longer than normal at this time of the year
> given a lot of folk are on holiday for next few weeks.
> 
> Still lots of time as this will be 7.6 material anyway and that merge
> window is in 10+ weeks time.

Queued up on the testing branch of iio.git. Note I'll rebase that on rc1 in
about a week anyway and in the meantime any additional feedback is welcome.

Thanks,

Jonathan

> 
> Thanks,
> 
> Jonathan
> 
> 
> 

