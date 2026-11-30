Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997661;
	b=sJJdAV6nZFqoxOqA/qYMxjW3T4rgSLElFuQgF1GPdXMMVUj2F6UTfuL3Ledli3JCkh2o
	 pEW3Nykuuhq+aUpSqxZ3YsdLOcyrBcuJ8FOfyOgQ/Bi1RDDGbH3AbBA6hRJcRZvUeBuNm
	 H3V/IGsKpVe5mZJuRD72as0I3yfJiCbJKiDkPsgD6GwVQDsRiRekaZXMKNJ6qeVkeQaqz
	 UUblVZbFBJ+r3hfQB/0FJr4aUl0ExTgFcoDn2tMNFb1dsz4r3Nawr75n+0S2yW/oEHOcD
	 FiCt0wC7sEtv27ujXc1zy2PfdXT/H/ZEuqN6I+t2jm7Ui50J63lor7aaSNY4YgL0Z4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997661;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tD6JoOQGhv/4c4I5BbargEzLtCJM00k4nSSoeZo19Hw=;
	b=rK4W+WMyDkmmp5yJ4YMcEw6znCaZOuYeyOK7yUmXZy3TIGWQET4Dri8QNBaHKgGiu3rM
	 KF2pNXyzSy4n80aPZLfI9Alex7PpO53ph2xoBiey6NVnTye+1p5iNEwKPm+iFWEnIV6z8
	 cC80EhrDeMGNqgJWegnQkoNomOdVmd21pIJjdY73Hxm8dJSRrLKd6YIPgHHxstOy8GVds
	 +oJ0stHpgarnKXww2ZakItNeelAtQV5gm4OeCvD/3Iy1TNyK8lConYzdkGk7sgo2DFPnJ
	 Qsr6d3NOPi+5K5ARtmzBJYFOeZSDqXdzWlleSi1LHXz9ff+wP/8eWkeaIqaoxh4ji8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwTbXl0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E1D606A329
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwTbXl0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E691C1F0181E;
	Mon, 30 Nov 2026 00:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997661;
	bh=tD6JoOQGhv/4c4I5BbargEzLtCJM00k4nSSoeZo19Hw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iwTbXl0FZn6yXt1PPfrr/Rada2zWezXRfjJjSaLuqurTeg7EZqrBTi4k3pfuTsKzZ
	 FzyzJPw1FKuSMKHzfV1NZx81KVqYIRT1r8sS4vqjrQ0XAFMReMZwofU6MRd5x7kSus
	 gHHFeRhdDnyeLKjmc0dxjAQ8OS9bS1IbPfZ/QJ3vxFMtgGiiOmkJQvrDdSTgAC1s8U
	 a31p4K22FUp4Ifl7h/5MyvDpac22FIyKyR3HnjUEm/1TMUiNHeUyBzj7C/3eDDbxwf
	 31nhwqKrxlgFhPBcRZnRRQBVhHrsvQ6sbanCcWprG+SGd5mP5FN/jw82tQCg/kOG3H
	 VBiI97zjSCLAg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:40 +0000
Subject: [PATCH 15/15] iio: potentiostat: lmp91000: undo immutable trigger
 on unbind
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
Message-Id: <20261130-messing-immutable3323-v1-15-f44aa3082603@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1859;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=hKA6QEP5db5QzMQ+9G6G41P2fSGnK/PCRoArld9Xj94=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+xa1u6Pd9X1It4vGUY/x4+hi4cO76j5qySD
 TxbQhPBmJ2JAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sREcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiMUSEACVXlGffrMGtbdZLKtVqMaf5b+Lmffi9UJg+jHjrlPSI/g
 k+sARQF9oet+oTSWoBZRztqEBRgPt253lym9Zr/DVXet6y8bgXEx8+dxzR3xjSh1+h8X/bppO44
 6Sx+svtazzLz0nJgG/qXJ3Up+iyfr0XvXCONSeHhxR1zJ9B+W22F22E7359WM+yPnuAvvT1xLrr
 Npo0C35lGAJxqBynOCWFL8wwLbPR44DOiEypMuLhFvLNWHWPOSza2LGqk7RQ3qd2jGT4QL4nkSu
 zb6J1qxzd9WDEIVJO4S18HEGVmYx4FP3ngy1rMWeTaaNjmljVM+S8QY5KhM2HbSDhrerRPoSwP0
 KIx5q2mYmg86eV1yXMS4sMx+zeBXMZLVvDHNY0qxHUFCq47dXWxaQLHqt8+UUeb1r6d1dyfU0I2
 6x0usRuM1B6GAx7qRmrdfX7PhaZjbaj+2drNDrZghmC0sO/pmq4Sb0C90zptoRKXGVoOFa3y5Fa
 4kjxpHBBwkcysSvhW3t3ZXB7ltENOgKw6D0MYeo+gmQcBsb0ifF5oLqpsNcbF+3dsVJIYwsnB+7
 0VQLqn8HG0ovJwKgsZ012hw4GR3riGJSPYHM6yCcPrLZL3jUknSUqdEKFWmrR2SLsXO2eQvaoPl
 Lh8WKf/uEqgC3hqkFWGo4gW/9rubY9K0WKJVRtg==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The driver sets its trigger as the immutable trigger of the ADC device
it uses via a callback buffer, but never undoes that. On unbind, or if
probe fails after that point, the ADC device is left holding a reference
to a trigger that has been unregistered, which also pins this module,
and binding again hits the WARN_ON() for an already immutable trigger
and leaks the earlier reference.

Use devm_iio_trigger_set_immutable() so that this is undone on unbind.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---

LLM assisted. Built only. Probably a long shot (given the fix sent
out earlier today rather implies the upstream version of this driver
has not worked for a long time), but I'd really like some testing on
this one if possible!
---
 drivers/iio/potentiostat/lmp91000.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/potentiostat/lmp91000.c b/drivers/iio/potentiostat/lmp91000.c
index b32608423c58..ea5c8309159c 100644
--- a/drivers/iio/potentiostat/lmp91000.c
+++ b/drivers/iio/potentiostat/lmp91000.c
@@ -301,7 +301,7 @@ static int lmp91000_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
 	struct lmp91000_data *data;
-	struct iio_dev *indio_dev;
+	struct iio_dev *indio_dev, *adc_dev;
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
@@ -362,8 +362,8 @@ static int lmp91000_probe(struct i2c_client *client)
 
 	data->adc_chan = iio_channel_cb_get_channels(data->cb_buffer);
 
-	ret = iio_trigger_set_immutable(iio_channel_cb_get_iio_dev(data->cb_buffer),
-					data->trig);
+	adc_dev = iio_channel_cb_get_iio_dev(data->cb_buffer);
+	ret = devm_iio_trigger_set_immutable(dev, adc_dev, data->trig);
 	if (ret) {
 		dev_err(dev, "cannot set immutable trigger.\n");
 		return ret;

-- 
2.56.1

