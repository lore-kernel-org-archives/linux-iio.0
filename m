Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230645;
	b=oUphXxnBl1jAN8Irt+cbh8V9Dq0VZuj3hRI79fh2cUbspPc8zXYzpOC/w976s7R/euzG
	 VC7svELl/2v2URnFf3qTJTUX97NANvQPiGQh+hxa8I0lQ5dv57+yq4BFt2KErgS6no5ic
	 e6a7fi58b/K2u3etH0auZP+up5KBkHC7hKnB2X6IIbGxvjiXCB9jeMTBDOlpvTeyI1/zs
	 t3yPhIIpXvMplAxh0KvdfoZsKLNCP0Ms3UzxzMAyF/FRllvkFQYKXfEPcj8OCU59PsVL9
	 TS4DAu3wIGr/AZYyVtahkeAWEEd2TD0DA/d07dksakn5lrZrEVynkqBZNXiyPWZXuhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230645;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpD7i3sR7YEQIubCja2MgB0oZR55Sl8Uy50eXhL9l9M=;
	b=CBwvfZn9WeNu4Jlxyc9wfEJc57Vb9JiS7ZG+bVhj8IWSKGDV/3i0xPWVXhmUQS17RDjJ
	 bYofoiAK4iiU6vCbJtDXZFWBpiQFn+huVW4HHuwAbT6HK6hs0DeWI259YdoNAPaUxWYg5
	 nCRyckthw7eOE6hcm1+00l+TBQqVY9FWnK8MBGTTz2r8FoOMh/fgwC4XZXrNBSDhM5V/c
	 /2RCZjsepdNUMV9MGILqbz9VFu3UCfXO9dH6FssWVDHiCPXOuE+kWUKD7BteJb6NVzXxR
	 jMfNHjKCDhxtiBOkvuGEKTP8rH17esSH5Y+iy4B6XRepx0rUOXqD7LANTHNu6TeSdAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZeg2eoh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87683606A682
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZeg2eoh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230645;
	b=QZJcTdQYqE1f2fUiDM+oMbQj3Khi+CHYQBIE8QJlacJJP53uxjPF+PmOVTxFfXerTsmc
	 WrYMRs6cneo149ZV+nKf0jbOK7GYFanR6aMOQNXM75Lhdyejm5wM4NvkKFXeLTX0+wOvK
	 iDDA/strdNyXX8fKxmCQ+IEKZ/bFHAt4BQyBKzVHmFKmR1gfhMa2ujoBKX8U04GdvgIFi
	 W7Zd4QJ6/3fB2BbqpM+xXdld0iFtcNkWxP3ii9wl43FECtSi2yejd3m49ij8+p6mKfxYM
	 XaDWBIy13cXFBaPvwioyGzBu2LwV/5cKbQgXB6siKNMtFQlGZrGaIQeL1v8c6Uh+izw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpD7i3sR7YEQIubCja2MgB0oZR55Sl8Uy50eXhL9l9M=;
	b=Pz/CIdXnzoi+q6Ol4lmalEcOk8leAGgblJA2F4RwRq+nHirP0GBPb1RIC5nkb1vK2p48
	 C6K0pJWL5qLsiwce9lHMUK/3qpydImMoS15esnuak9WpkrBztQFFyDmMBw9nhdrmx9g5f
	 n8qJbVf8K3ozhHuc1BcBuhDtIvXSNaKIWxe7J4Gani3apW2MuSPgJS1UT8o391JFUx3Xc
	 EZBoSXtMGRdo5VashZ6VJWZsEzxszbh/Ve3gUIStrRhNYbBcKQvAKlfDidt5OLdSoezSP
	 QQXFfEPLDXj3CjfDgXgKdZhtG8zXpUhCaH6bamBnDNfAVWAAh2rrhR6OoVcBZ+IBLLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AF6A1F01563;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230645;
	bh=XpD7i3sR7YEQIubCja2MgB0oZR55Sl8Uy50eXhL9l9M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TZeg2eohVs9uTDOGu7NQsPxK94Da8MtSc1PbysrtafheM965Ls7AFoUp5lQpvd8Ta
	 fUw4JWHR406FwdncUCvHkKSWaQql7X1qk1wy6Uq4wYFRgQfiwhrgRapqFNky4COc8A
	 BJ6kYq0p91GWkxSkF83xDjYa3epgcyFhVygstflJAhC5pfIF6VjBwsyGXgk89NFJ+L
	 3Ii3FfWjiqRw9XRd5JY42CuM3Tg1VvvN1k0E0T6cDtDxB5mNQRRH9JbTy/8Yr4B4Sr
	 VGtn/hmZJfBkliDYPWMXYP0Eo24MoBDYqBoBkOgemg866pwVYifeh/N+2/nj9LAlRq
	 DUoHyA58LIPCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FE8D539F1;
	Mon, 14 Dec 2026 06:44:02 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:02 +0800
Subject: [PATCH 2/8] iio: temperature: mlx90614: fix the IIR code written
 on the MLX90615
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
Message-Id: <20261214-iio-register-value-checks-v1-2-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
In-Reply-To: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Jagath Jog J <jagathjog1996@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1598;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=T9gPfP7onTfIY+RiwzttYu26xyMGl5LSVsC4tbGUdw0=;
 b=AUEPMdiZ+06huDyJfgYek7l0Rf4pzwq3HaQouu9GyEtaLXUfRFazhB9Mac+/99d8SgLlkDBpM
 2ZIRQMjAZy+D8u2zO9Os/YlKy9on/D/+nR2tnzL4H5NHEV3EHHn+cOE
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

On the MLX90615, iir_values[0] holds the rate of IIR code 1, since code
0 is forbidden. mlx90614_read_raw() reads code c from iir_values[c - 1].
mlx90614_iir_search() starts its search at index 1 and writes the index
itself as the code.

Writing 0.5 Hz stores code 1, which is 5 Hz. Writing 5 Hz fails with
-EINVAL, although read_avail lists it. Writing 0 matches the unused
last element and stores code 7.

Compare the value with iir_values[i - iir_valid_offset], as the read
path does. A write of 0 then fails with -EINVAL, as on the MLX90614.
The MLX90614 has an offset of 0 and does not change.

Fixes: 7699e975e54a ("iio: mlx90614: Add MLX90615 support")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Noticed during an LLM-assisted review of mlx90614_iir_search().
Reproduced in a userspace harness. Not tested on hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/temperature/mlx90614.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/temperature/mlx90614.c b/drivers/iio/temperature/mlx90614.c
index 4f79da1f905e..df7dacc59fde 100644
--- a/drivers/iio/temperature/mlx90614.c
+++ b/drivers/iio/temperature/mlx90614.c
@@ -154,7 +154,7 @@ static inline s32 mlx90614_iir_search(const struct i2c_client *client,
 	for (i = chip_info->iir_valid_offset;
 	     i < ARRAY_SIZE(chip_info->iir_values);
 	     i++) {
-		if (value == chip_info->iir_values[i])
+		if (value == chip_info->iir_values[i - chip_info->iir_valid_offset])
 			break;
 	}
 

-- 
2.34.1


