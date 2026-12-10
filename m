Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945758;
	b=Wn8Q8Z08V08fSe5zxXUu4mI2UoAFhfPzLs7huM2P+1gMCWlZtaNo9sL1tYnrAketZ2i6
	 g10sKjGFl5AYpviS4MagrYR86NqUSZlLJihi2Z4bUSz73pV50SdtSygDQ0FqoDBg/92mO
	 aoZ4X2nD0cFzwv/9EGlnU1LxEKInoM+THX4Q+II+If/spgdbeF42mTIsLaswqadjx9aT4
	 3hf7bMb2JxVV3XprrsNtle7Q6DH6JYX/4TFKd0pK7Abw7p1B3fsZPSVHlGjY2ItXLo2ZL
	 rYLhjSUxABbThv1ii1yyMG07QgBuv3+wK/iYCvSfPppLnsndwnlzLH7e6/SwWmFdWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xa4UldnJJ8UtIFgcjqDfWk/vsPuvnR69odOENzyTElI=;
	b=w/olUj6mnE8zvzyKs0CShJAMoWnaCaOU5scFJRzKHaeD9sqx7THAbAVPW+2F0aM2rnLL
	 ejf/eQWz6NXP9V8T/2Mw17345Q53ygWDrC80rUKrx6t8PKuli0zj3VHnbiQ+mu5m6cNbM
	 NgIWHVl305y15bHXdAqeo83QrnkGh4VFlYPhamK0zg+gCXIe+8iH5D4oNQDhdJ1S/88s4
	 GGrDFbv3eh9OcdT8yOI1zy5HDC5gURRMBTI3iUo9tmtbt9YfF+KVfynxh6yjchgu/hkST
	 uDviXaqBfKYjcVCuHtBMTW+luoS4pSu0t8P5YS+hc+g1bxBCRWvPAELtZvX7E8bEGag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bW5LNXSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE1D606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 23:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bW5LNXSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613AD1F0092B;
	Thu, 10 Dec 2026 23:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945758;
	bh=Xa4UldnJJ8UtIFgcjqDfWk/vsPuvnR69odOENzyTElI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bW5LNXSDyNbEMkFHj/VbD5BzaXjUML1Yd1ifJ+EHuute2zofLBU/TguMefMLdKYZG
	 dvnhyoQqkpAuS8xsMoPKYispaSj1qiz84XOfOa74UAc8bcEeU0Lr67NAqJMgvkRXY+
	 GG6MLWf2VuwEXAWj6QW9NfYN8BWhNReaY2uVySUuO5V452ycFg3EiPba8s8rkrlXOx
	 4vTT3wtG9NuOzJyGEdkixOzsnOrKi7UMme0czxLVkvUBO41148H1bqpfok1aXSATKR
	 /ormPATNK396cSUJcP3cQ520Ga2u40CjpfyDTsfoYvVrexGFWzaZiGfeolyKwx7IvF
	 6p5yLSGLRiEtw==
Message-ID: <sashiko-outbox-262200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/3] PCI: Replace whitelist/blacklist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bjorn Helgaas" <helgaas@kernel.org>, linux-pci@vger.kernel.org
In-Reply-To: <20261210232256.2020426-1-bhelgaas@google.com>
References: <20261210232256.2020426-1-bhelgaas@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:35:57 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("PCI/P2PDMA: Rename whitelist -> allowlist, blacklist..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210232256.2020=
426-1-bhelgaas@google.com
