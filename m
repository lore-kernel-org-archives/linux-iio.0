Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997637;
	b=wPsIh1gkNtyya9YRp3SWFy9hu8JkeTg0b4q9EpyJP7EdsEdyw5/OdFC1QVw6P3SZGrck
	 6f3RyWcesj0gye6EOZvwbYe6MBVfta/XIgr6yraeuU2gRk7t+/kDm1YjccMFJ2UxFyTbk
	 EeX3Unet4F/1hh7I7m90hiE/0LstlkysyP7O1hKIgdxVMIeWLt/Z8OPL0/Y8YBrdn5bCU
	 2yGF94jd4PjJxSar2t4TG8hIimVoI0fufEGBuEkkU6hEEkxbw7mkvEkugRlwyJ3HDquSk
	 3w6LICUXZ3VcAdPJwbCVgJVlFEURKOqhv1++fFOZTSxNZHr1Y5ekjYcC/aeNH62FXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997637;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QPcOfc/XIpV73tWtk2Kbh1wUqtDsWdfphHXFNc7eGqU=;
	b=v0s1vGOSMmiVHXjJj3DEpDfrxsvMNTGpZhLcC/JO/qSMOAjZezf3f5GHgNGhV8hV0vWa
	 RldTKaEHcA3yUK0PD7F2CR/jXDKhQf9t1ydqWwxiColJZeuCs1dHixVS1elEkLb8+Sfvb
	 fWTxYiclE0r6CwGCcx9+9F+5Cnzuc3Kl62WeFiAacwv5XYxa/hl5BOnvhttBhW8xdXKJZ
	 8J/3gLB8tYOal8HCtzTH+MnzPQl4BqO3OQ4L1SSuaX8dVCgvA6xb9TW1V40Jf703Ax8fu
	 fDUBxvnWj7APkcrOmkqeRm6fvGBr2t1G36P6Hgs9/5X4bV3nKEg3ULkZM0X/AxQJ4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9kbjj9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567B9606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9kbjj9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75DE61F0089F;
	Mon, 30 Nov 2026 00:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997637;
	bh=QPcOfc/XIpV73tWtk2Kbh1wUqtDsWdfphHXFNc7eGqU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=R9kbjj9jZbryXBPWurIZ9CMSjuKCoCm+FXyF4G7xK21bgZ4fI6CI8FPFZ7PABsUtq
	 rqf1NaaLBeYMZtVQ9/koYrnaYgaDG3HOsCqj5tPMrd3s7/CE8Daw6Gnpsa6yBNfuih
	 Wf3HVuOMAmtZS2HumOYR1KtEmShPfoCdDHJjOUd2S5mqYf3BW/oAAyM37jYwG83KF0
	 kRVk27qkUKqH4qi8FWFaWwMZ09bSLtfOn76rdOu8gpL2OfnP3KAETQfe9a4ll0O98s
	 r8gvqAdYoMw65kpaPrfJNhS+SzfcFORKgVby7yDOp+u5mXUAeFGpsyBpFSE+OdTjyp
	 v2mBRSba8ZO2Q==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:31 +0000
Subject: [PATCH 06/15] iio: proximity: vl53l0x-i2c: use
 iio_trigger_set_default_immutable()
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
Message-Id: <20261130-messing-immutable3323-v1-6-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2397;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=fMs1JlcXc6DDLSk7ZXIHZu79fQuYa4G542qrPVaVOMI=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wSwmYGv/Qw+xTH03yqkr9QwW7ZWihJy5Rh
 U82OU0jxuWJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiGeTD/4jjZx9CAVUVODNfu+QRKbdP+J+6pw3rMNtDpD5Fk2gvDU
 SBPpQ4MBUWtd4O7ExG6FjJSdOYZUK7yWXHjQZGYd4RuAaX6n2HibkmITkqyUm/iJ7YkjjeoOGuA
 gc4ETqxlFjvWboQ+ZPkObJBrM/H05zO81A2kI2HPG+pODOmA00IiHaX1jlqYjOxDDMujJjHCugF
 r7jcWIn9VxpT8prNZra+e1SCy2nNSdDdTRICXgwoWvLoPYEGrD1ssO/Gn3JXSfyDCMh/0YjRqU8
 7yp6tvsyc35Db/TPMQwLgMzQY6zK378N84X/q5fbq0XwGAqz/WqwfzQ+f6tJqp3ixFw99pXl5Ij
 SypnukScQyl8dTRRgU3FQfaHKPCPl2HEUvD5uwzckNpgq/Su8xz+kTCkYPtYPAK26DOI+BqeLx1
 LQM63gBBO7LeFDIcyA26LgSgwxdBH7OU9rYmzcJgJcJHt90AC9Y2IEMgPleTVvkGU1bffXpuH8S
 cYFmRM3lRZryCkWgoUhhZ8TofRfP1Cw46N/HTz267OShz48+5wHjRcbKPZKIk2qlCV+VGFswGQI
 ZHfS9zrQsTsJWOvePdNLKyoWsmFQLlDmk5iktmTq76UDxpm72CUqSBdMp39bPKz7A/N5VvPllmg
 fjKcNtYC/3R0GTcoc1DBJ9XdIBlmWfrr3j1MRjA==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Use iio_trigger_set_default_immutable() rather than taking a reference
to the trigger in probe(). The IIO core now takes the reference during
iio_device_register(), so it is not leaked if probe() fails after the
trigger is set up.

The driver only accepts its own trigger, driven by its interrupt, and
used vl53l0x_validate_trigger() to enforce that. That callback is
equivalent to iio_validate_own_trigger(). An immutable trigger
gives the same guarantee, so drop the callback. Without an interrupt no
triggered buffer is set up, so there is no current_trigger attribute and
the callback was never reached.

Potential userspace ABI impact. Previously the trigger could be cleared
by writing an empty string, or any name that is not a registered trigger,
to current_trigger. That now fails with -EPERM, as does selecting a
different trigger, which previously failed with -EINVAL. Writing the name
of the current trigger still succeeds. As the buffer cannot be enabled
without this trigger, clearing it served no useful purpose.
It is possible some userspace may rely on the teardown behavior even
though that would never have worked with existing immutable triggers.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/proximity/vl53l0x-i2c.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/proximity/vl53l0x-i2c.c b/drivers/iio/proximity/vl53l0x-i2c.c
index 6c595e647d75..8019b4134ae4 100644
--- a/drivers/iio/proximity/vl53l0x-i2c.c
+++ b/drivers/iio/proximity/vl53l0x-i2c.c
@@ -237,16 +237,8 @@ static int vl53l0x_read_raw(struct iio_dev *indio_dev,
 	}
 }
 
-static int vl53l0x_validate_trigger(struct iio_dev *indio_dev, struct iio_trigger *trig)
-{
-	struct vl53l0x_data *data = iio_priv(indio_dev);
-
-	return data->trig == trig ? 0 : -EINVAL;
-}
-
 static const struct iio_info vl53l0x_info = {
 	.read_raw = vl53l0x_read_raw,
-	.validate_trigger = vl53l0x_validate_trigger,
 };
 
 static void vl53l0x_power_off(void *_data)
@@ -374,7 +366,9 @@ static int vl53l0x_probe(struct i2c_client *client)
 		if (ret)
 			return ret;
 
-		indio_dev->trig = iio_trigger_get(data->trig);
+		ret = iio_trigger_set_default_immutable(indio_dev, data->trig);
+		if (ret)
+			return ret;
 
 		ret = vl53l0x_configure_irq(client, indio_dev);
 		if (ret)

-- 
2.56.1

