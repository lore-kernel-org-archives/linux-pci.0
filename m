Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080572;
	b=vwbR/dOsi9PTFJhHayq7mMdyPi3rp5/6TltHxaWW2NAqYcc1kjFcFDYBGF65jRhVND8i
	 rP3moOZd/a4O/W1ZG1wWlm7ZI4SX/uIRDPePPxMR8I/eHc8KUuhqelM0lrtPbkOPAS338
	 ytKW9NVbYgGdf+meifNORnTy12SpIRvzH5o00bVhpWeQswWleFWnQqq5A8e3KSKod1GGL
	 erfcwv0hJoI7V00r9YpV4L/gnq6MQwyco5tfeyuk8IIXJy0w0TzXXgKnvswkorCiGE7ia
	 k6MupgIz1CYLIAMbKaJNsdQwaWwlYB7VveacKGB/wMvcbdrJMYNCECe4tF2iNIj5MuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hoenwlJXWS6+aGm+lIb/hxe7EPwB4PyRWuZLPIAJ3kA=;
	b=t9xx9RQ2nYwjR8UPZomDAPGjT8As1hsydYZviPyIEeuLEcuNLegqugwcCTr+omM7FG8s
	 m6YEFmhWb3wTjENHSNMKviSi3+6A/aDJluyD30E8/twPGgah18x5ln1g4sWsDCF8IxX8Z
	 O5vkljG8xNlhUkFsEtatXbcrN7DfO8qRotS3YK6aQyZQ5/WDvMGfSSzp43dBylmBjB5Rb
	 AAzKqyZ8hFZj+I+ak6vJFzEr3Y6rC3X74cDt/IDbzdu4qlsJG+LIWXioNqm7ENRFiCjFd
	 b5otcHUeLiMPc/CjBD79v/xyOP100OcJxDtNjMJrPWbLY8rkTkpZxGTRj2qAzVSpyow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mQ92k/Qp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545D8606A325
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 13:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQ92k/Qp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72B51F01562;
	Sat, 12 Dec 2026 13:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080571;
	bh=hoenwlJXWS6+aGm+lIb/hxe7EPwB4PyRWuZLPIAJ3kA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mQ92k/Qp6uwUuuXqPMCyKpcaPsV0PvJOmojCAZYLTnN23YNZe2ciyhVHJsa8hmRI+
	 Nbrr/GzCPh7NEa33Ug6kxD/Y6NvMsVL0VQvSEFRCUhwq215UsdD5jZrOwHraKwRhYf
	 xFgm+5xA6SoWik/HQ6W63zY+s4dz6CyzItyB/UcLeFe6KGKW+5HSwVszqtwpgs1G18
	 hMh9cf8rSHd14ZGrLrYNR0Pn9Xk5dqTrq8rrTVS6bo4z7mo9+kwxQZpi/gKOamlYIF
	 DjgwieOJ1wY7Mpc3Xh+Qx+pkJ6jDezREZtToj+rRHI2IlDHzbwXB6F5rXeVnrU+DOC
	 5qK8bWEHUAUdA==
Message-ID: <sashiko-outbox-265565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/7] cpu/hotplug: Run ONLINE startup callbacks in
 parallel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saurabh Sengar" <ssengar@linux.microsoft.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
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
Date: Sat, 12 Dec 2026 13:02:51 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 2, and 7: no issues found.
- Patch 3 ("x86/mce: Set up the online hotplug state on several..."): 1
  potential issue (1 Medium)
- Patch 4 ("topology: Add the cpu_capacity attribute on all CPUs..."): 1
  potential issue (1 Medium)
- Patch 5 ("x86/cacheinfo: Don't return the AMD L3 attribute gro..."): 1
  potential issue (1 Low)
- Patch 6 ("cacheinfo: Set up the online hotplug state on severa..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212124607.1623=
011-9-ssengar@linux.microsoft.com
