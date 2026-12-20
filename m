Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784832;
	b=UMGJEASI7TNAR9KZOI/gkR2qGdbjTs65aDMdXD/OsYT8FllXtr2p5z4hxb032V6eXYqj
	 4fOsWRAqiexMXY3eVlkgcTfkN4+yfqD+j7rplQioMjGNkhLAAIWZAda8v3B8PWNUgM8N3
	 yG2LjLN7NVzQ5PcjA6MVmYNW0A1qbgqplf7hlSVELTGeHJiFNi3MXMBWqKpOFW1mJX5gi
	 DyuO93L2HiFXQ96I63p4a/YeB5xcq7iO7PQYow531TyoB3yzxa30Oiv129D4oo/69kn4G
	 cOwQhsKqchfUfOfkPH7nUBl7C78RELL4Iu5OCu8iNqeHPAfVc4am2Aw7tMXja3Rma3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784832;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BhXRt0tIR9OQGUIHpjN0zjAAtdx/rUvecM/gFx/GCSc=;
	b=Rosr2y83TUZ5v7821Gg84oTzBx2JyKXiymQ+E4aqF6ydp5toQdfdS06EQqUTBuS1vdHt
	 aUwtI6h5pAOa+/xdcLRdCvUT4hWyDi/fXN8MPeUl59BP/mej2pLTAXW6T/nApRgEMc6EI
	 ojxw97LmFDZEbGevP1jowfKeIlGSZNrZQ9zVtB9B/2nGcMY/TAXHz1ixsHz1Y+HajItF1
	 9eKkydNc/YJQs0olE4nXomtfP4ZHyWYZKx5sJAUiuwxCUTnsXjL0qmo5joOmIFERhzE5j
	 +qXsucuMDbapUmmFzdByI6xn6vINIlgpmlYCCkoRqituDU830rzwY9WPwGiKNTY2VRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLqN10iB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20215606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLqN10iB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172AA1F000DA;
	Sun, 20 Dec 2026 16:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784831;
	bh=BhXRt0tIR9OQGUIHpjN0zjAAtdx/rUvecM/gFx/GCSc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lLqN10iBUZOjRO75XYqWzL+Io67RADK0ha+sZdkB28CkjX0cH5mr40A6r3Rp/VScI
	 ILVnYnFkWFHwNd743oGAc2TnwQ5MtDvTop1AAC2z2a2tbwPI73/Grmh64nVRDfmb8G
	 GuLFUhCQkctpq72EqFCZTOycZR6eId9L8s3I3O/IPoaUJbDXLHqB/ubnRmKQ16Cyrv
	 wc0koBJ3e9Zb0gUsG3N+hXxq61H4Hw2QhPngve5HydxSevbNNku8FQUfLkd0qjUywI
	 jIPux15a5gmYz5toTdOzqOT3hoUvGHXAIPloJi/gXIlHPS8cgs1YG7hZFDDxB1VAbJ
	 D5rBRhS2icMyw==
Date: Sun, 20 Dec 2026 16:40:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, Joshua
 Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 0/6] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Message-ID: <20261220164023.453ecbd8@jic23-hlaptop>
In-Reply-To: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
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

On Fri, 18 Dec 2026 08:57:50 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Serialize SPI transfers with a mutex, clean up header includes, and
> avoid dereferencing a NULL spi_device_id pointer when max5481_probe()
> is reached without a matching firmware node or SPI device ID.
>=20
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
A couple of tweaks called out in the replies to particular patches.
With those, applied to the testing branch of iio.git.
I'll be rebasing that on rc1 once available.

Thanks,

Jonathan
> ---
> Changes in v4:
> - Patch 3: replace <linux/err.h> with <linux/errno.h>, drop
>   <linux/device.h>, replace <linux/mod_devicetable.h> with
>   <linux/device-id/of.h> and <linux/device-id/spi.h>, and list each
>   added header rationale below the --- line.
> - Patches 4 and 5: define the per-device config structs in multiline
>   format from patch 4 to avoid reformatting churn in patch 5.
> - Patch 6: describe the missing match case (such as driver_override),
>   fix the commit message typo, and add the Fixes tag.
>=20
> To: Jonathan Cameron <jic23@kernel.org>
> To: David Lechner <dlechner@baylibre.com>
> To: Nuno S=C3=A1 <nuno.sa@analog.com>
> To: Andy Shevchenko <andy@kernel.org>
> Cc: linux-iio@vger.kernel.org
>=20
> ---
> Oscar Alejandro S=C3=A1nchez Lucero (6):
>       iio: potentiometer: max5481: Protect DMA buffer with a mutex
>       iio: potentiometer: max5481: Group IIO headers separately
>       iio: potentiometer: max5481: Add direct header includes
>       iio: potentiometer: max5481: Drop variant enum and use individual c=
onfig structs
>       iio: potentiometer: max5481: Store chip name in configuration struct
>       iio: potentiometer: max5481: Use spi_get_device_match_data()
>=20
>  drivers/iio/potentiometer/max5481.c | 74 +++++++++++++++++++++++--------=
------
>  1 file changed, 47 insertions(+), 27 deletions(-)
> ---
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> change-id: 20261210-b4-max5481-cleanups-8a4ae610c3f5
>=20
> Best regards,
> -- =20
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>=20

