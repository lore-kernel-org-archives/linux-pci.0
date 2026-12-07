Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660902;
	b=dPYiLKZn1EZNteEAdS+2OHYAnEAcIfYGrIS43sloB2imEUZiHP5/ilSsd2NdLm5pR7Gd
	 gDl8UCxIfHS2J1Xdvy39AOZ70en85H43xlfD0lKorLClryT/xw7zemUy8UvlxdvWpAd1u
	 e0dcBgviWEMfj7HvyYfNF9LeVr9ejx1sjFnIbmu5Dm7PdohVDAEab+ATq0+/INgQjHzUx
	 JVUiYKiROHXpF6P+kjXOfZpy/TVIZ7F9idvMUHF1AVK4A6GHQcLNUgw0iASKUnZjplJqg
	 0J83LVaBRr9NTIpQMfuCC3V9PR7YiUvnDBcVBJ5YSIsk0coZHdHCPL9HWZyuMynO9Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CBll9PqSB9m1xjV/n56jGVSuXI0HPYx2m4PFbT0Eo5s=;
	b=V+sHz2zN37mtUrEYQGCmZJz/PUcWmetZyZIKqMEJBLsyjMgidF7H9vldLpsOONaFFMgm
	 UHNExnvCyhG/RFBDIMfwOaGPQpRiTi8Nj/MsYmN+pfz+aMCTv3lVyfJBb4zhps9EiGIML
	 vjqfvW4Tfs4b4Oxfn3kG/o02zTjttTNV1qSrZFj1vDKAcCUvr+sxoqMJmJ2fdZgdbyIPa
	 I4fh0qOCAHEJsx4FyucZohohUm/FySOBxswl7Or7IyPx3HU2v+ARFq0U2+NB5S5XHct7h
	 14IV2vJ+YzuFg3K8+kKzGSvM5Dib46Of3on6uagje07IAd/D1pAmjVkxGyO5/gwydRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHnq4mvM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6A2606A31D;
	Mon,  7 Dec 2026 16:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHnq4mvM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76971F00936;
	Mon,  7 Dec 2026 16:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660902;
	bh=CBll9PqSB9m1xjV/n56jGVSuXI0HPYx2m4PFbT0Eo5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SHnq4mvMXR4Fj6hwgne/hicqMivLpWfRTwM1vLCyvOjv6T69YB/ZL6qh1kYyzzBso
	 jmmACGRCrfbhpJbtcZ2DaZRck4ditVUXUofK+BwvOsBxtncXm60+CvxQPNz4N0JMtB
	 MsYT9r3XWN+94rieg7HgBWqC9my+Fo1wxz4G1FB4nv7jq8iN3O1HB4yBgbTHAAvWsM
	 I4WslM4mo11dhfQzEtUo/TikwcSSODuQb8kxubVjY+ofoFAl/Z9JwaNaayvfKA95+I
	 iWZ4VFHNnP9AKnC1P3CiiXKAeWmtAoMqF6P1wI0HQSJCIr8u7W6x7QpFgFQxXYE1TF
	 oE6U1OW7SEiwA==
Message-ID: <sashiko-outbox-254471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 14/14] vfio/pci: Expose per-device TPH state via
 debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-15-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-15-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:28:21 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] vfio/pci: unsynchronized reads of tph_vcap and tph_opt_in in
  debugfs
- [Low] vfio/pci: stale tph_vcap left exposed in debugfs after open
  failure
- [Low] vfio/pci: missing ABI docs and stale comment for pci/tph debugfs
  file
--

commit 5450fbd7d00787b340bcf740f37bacd1aa9e62e1
Author: Chengwen Feng <fengchengwen@huawei.com>

vfio/pci: Expose per-device TPH state via debugfs

This commit adds a read-only "tph" debugfs file under each VFIO PCI
device's pci directory to report the effective tph_policy, virtualized TPH
capability value, and opt-in state, and updates the debugfs init comment.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 86c3f6ba5970f..5063dc69057d5 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -130,10 +130,20 @@ static int vfio_pci_core_debugfs_disable_idle_d3(st=
ruct seq_file *seq,
>  	return 0;
>  }
> =20
> +static int vfio_pci_core_debugfs_tph(struct seq_file *seq,
> +					    void *data)
> +{
> +	struct vfio_pci_core_device *vdev =3D vfio_pci_core_debugfs_private(seq=
);
> +
> +	seq_printf(seq, "policy=3D%u cap-virt=3D0x%x opt-in=3D%u\n",
> +		vdev->tph_policy, vdev->tph_vcap, vdev->tph_opt_in);
> +	return 0;
> +}

[Severity: Low]
Can reading pci/tph race with updates to vdev->tph_vcap and
vdev->tph_opt_in?

Unlike vdev->tph_policy, which is latched once at init, vdev->tph_vcap and
vdev->tph_opt_in are updated at runtime during open and close under
dev_set->lock (vfio_tph_vcap_rewrite(), vfio_pci_tph_dev_init(), and
vfio_pci_tph_dev_deinit()) and unlocked in vfio_pci_core_feature_tph().

CPU0                              CPU1
vfio_pci_core_debugfs_tph()
  read vdev->tph_opt_in (1)
                                  vfio_pci_tph_dev_deinit()
                                    vdev->tph_opt_in =3D 0;
                                    vdev->tph_vcap =3D 0;
  read vdev->tph_vcap (0)  <-- data race, inconsistent snapshot

Because vfio_pci_core_debugfs_tph() performs plain unlocked loads,
concurrent reads trigger KCSAN data races and can report an inconsistent
snapshot such as cap-virt=3D0x0 with opt-in=3D1 during teardown.

[Severity: Low]
Can vfio_pci_core_debugfs_tph() expose a stale non-zero vdev->tph_vcap
after a failed device open?

During vfio_pci_core_enable(), vfio_config_init() populates vdev->tph_vcap
via vfio_tph_vcap_rewrite().  If a later extended capability fails in
vfio_ecap_init() or vfio_pci_tph_dev_init() fails, error unwind skips
vfio_pci_tph_dev_deinit() and leaves vdev->tph_vcap non-zero.

Because pci/tph remains readable while the device is closed, it will
report that stale cap-virt value instead of 0x0.  Resetting vdev->tph_vcap
to 0 on the error path in vfio_config_init() and in vfio_config_free()
would prevent this.

>  /*
> - * disable_idle_d3 and nointxmask are writable module parameters latched
> - * per device at init, so a device's effective value can differ from the
> - * current parameter setting.  Expose the per-device (read-only) values
> + * disable_idle_d3, nointxmask and tph_policy are writable module parame=
ters
> + * latched per device at init, so a device's effective value can differ =
from
> + * the current parameter setting.  Expose the per-device (read-only) val=
ues
>   * here for visibility; read-only parameters can't drift and are omitted.
>   */
>  static void vfio_pci_core_debugfs_init(struct vfio_pci_core_device *vdev)
> @@ -149,6 +159,8 @@ static void vfio_pci_core_debugfs_init(struct vfio_pc=
i_core_device *vdev)
>  				    vfio_pci_core_debugfs_nointxmask);
>  	debugfs_create_devm_seqfile(dev, "disable_idle_d3", pci_dir,
>  				    vfio_pci_core_debugfs_disable_idle_d3);
> +	debugfs_create_devm_seqfile(dev, "tph", pci_dir,
> +				    vfio_pci_core_debugfs_tph);
>  }

[Severity: Low]
Should the new /sys/kernel/debug/vfio/<device>/pci/tph file be documented
in Documentation/ABI/testing/debugfs-vfio?

The sibling pci/nointxmask and pci/disable_idle_d3 files were documented
there in 586a989d8b0d ("vfio/pci: Expose latched module parameter policy
in debugfs"), and pci/tph uses a custom multi-field format whose numeric
policy values and field semantics are not described anywhere.

Also, the comment above vfio_pci_core_debugfs_init() still only describes
latched module parameters and omits the per-session runtime state
(tph_vcap and tph_opt_in) exposed by pci/tph.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D14
